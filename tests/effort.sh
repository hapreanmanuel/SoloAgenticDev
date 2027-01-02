#!/usr/bin/env bash
# Tests templates/scripts/effort.py with made-up session records of each tool.
cd "$(dirname "$0")/.." || exit 1
py=python3; "$py" -c '' 2>/dev/null || py=python
"$py" -X utf8 - <<'PY'
import json, os, re, sqlite3, subprocess, sys, tempfile, time
from datetime import datetime, timezone
from pathlib import Path

home = Path(tempfile.mkdtemp())
script = Path("templates/scripts/effort.py").resolve()
env = {k: v for k, v in os.environ.items() if k not in ("CLAUDE_CODE_SESSION_ID", "CODEX_THREAD_ID", "CLAUDE_CONFIG_DIR",
                                                       "CODEX_HOME", "XDG_DATA_HOME")}
cache = home / "tmp"
cache.mkdir()
# A closed port as proxy: no test reaches the network.
env.update(HOME=str(home), USERPROFILE=str(home), TMPDIR=str(cache), TEMP=str(cache), TMP=str(cache),
           HTTPS_PROXY="http://127.0.0.1:9", https_proxy="http://127.0.0.1:9", NO_PROXY="", no_proxy="")
base = time.time() - 60 * 60  # minute 0 of every made-up session
tier = {"input": 2, "output": 20, "cache_read": 0.2, "tier": {"type": "context", "size": 1000000}}
prices = home / "prices.json"
prices.write_text(json.dumps({
    "anthropic": {"models": {"m-big": {"cost": {"input": 4, "output": 20, "cache_read": 0.4, "cache_write": 5}},
                             "m-small": {"cost": {"input": 1, "output": 10, "cache_read": 0.1}}}},
    "openai": {"models": {"m-codex": {"cost": {"input": 1, "output": 10, "cache_read": 0.1, "tiers": [tier]}}}},
    "opencode": {"models": {"m-big": {"cost": {"input": 400, "output": 400}}}}}))
passed = failed = 0


def check(name, args, want, code=0, cwd=home, own_prices=True):
    global passed, failed
    run = subprocess.run([sys.executable, str(script), *args, *(["--prices", str(prices)] if own_prices else [])], cwd=cwd, env=env,
                         capture_output=True, text=True, encoding="utf-8")
    got = (run.stdout if code == 0 else run.stderr).strip()
    if run.returncode == code and (got.split("\n")[0] == want if code == 0 else want in got):
        passed += 1
    else:
        failed += 1
        print(f"FAIL {name}\n  want {want}\n  got  {got or run.stderr}")


def at(minute):
    return datetime.fromtimestamp(base + minute * 60, timezone.utc).isoformat().replace("+00:00", "Z")


def write(path, entries):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(json.dumps(e) for e in entries) + '\n{"cut of', encoding="utf-8")


def prompt(minute):
    return {"type": "user", "timestamp": at(minute), "message": {"content": "go"}}


def result(minute, tool):
    return {"type": "user", "timestamp": at(minute),
            "message": {"content": [{"type": "tool_result", "tool_use_id": tool}]}}


def answer(minute, id, model="m-big", tool=None, **usage):
    content = [{"type": "tool_use", "id": "t" + id, "name": tool}] if tool else [{"type": "text"}]
    return {"type": "assistant", "timestamp": at(minute),
            "message": {"id": id, "model": model, "content": content, "usage": usage}}


M = 1000000
claude = home / ".claude/projects/p"
write(claude / "one.jsonl", [
    prompt(0),
    answer(1, "a", input_tokens=M, output_tokens=1),
    answer(2, "a", input_tokens=M, output_tokens=M),                        # 4 + 20, counted once
    prompt(60),                                                             # 58 minutes of waiting
    answer(63, "b", tool="AskUserQuestion", cache_read_input_tokens=M),     # 0.40
    result(90, "tb"),                                                       # 27 minutes of waiting
    answer(94, "c", cache_creation_input_tokens=2 * M,                      # 5 + 8
           cache_creation={"ephemeral_1h_input_tokens": M, "ephemeral_5m_input_tokens": M})])
check("claude: messages count once, waiting doesn't count", ["claude", "--session", "one"], "~$37.40 · 9 min active")
check("claude: --since leaves out earlier work", ["claude", "--session", "one", "--since", at(59)], "~$13.40 · 7 min active")
check("claude: --until leaves out later work", ["claude", "--session", "one", "--until", at(59)], "~$24.00 · 2 min active")
check("claude: no call in the time asked", ["claude", "--session", "one", "--since", at(500)], "no model calls", code=1)

write(claude / "two.jsonl", [prompt(0), answer(10, "a", output_tokens=M)])
write(claude / "two/subagents/agent-sub1.jsonl", [prompt(5), answer(12, "s", "m-small-20270101", output_tokens=M)])
check("claude: a parallel subagent adds cost, and time only past the end", ["claude", "--session", "two"], "~$30.00 · 12 min active")
check("claude: a subagent on its own", ["claude", "--session", "sub1"], "~$10.00 · 7 min active")
env["CLAUDE_CODE_SESSION_ID"] = "two"
check("claude: the running session by default", ["claude"], "~$30.00 · 12 min active")
del env["CLAUDE_CODE_SESSION_ID"]
check("claude: an unknown session", ["claude", "--session", "nope"], "No claude session found", code=1)

write(claude / "three.jsonl", [prompt(0), answer(3, "a", "m-new", output_tokens=5)])
check("a model without a price leaves the dollars out", ["claude", "--session", "three"], "No price for m-new · 3 min active")
write(claude / "four.jsonl", [prompt(0), answer(3, "a", "m-new", output_tokens=5), answer(4, "b", output_tokens=M)])
check("a partly priced session names what is missing", ["claude", "--session", "four"], "~$20.00 without m-new · 4 min active")


check("claude: --alone leaves the subagent out", ["claude", "--session", "two", "--alone"], "~$20.00 · 10 min active")

resumed = claude / "two/subagents/agent-sub1.jsonl"
write(resumed, [prompt(5), answer(12, "s", "m-small", output_tokens=M),
                prompt(30), answer(32, "fix", "m-small", output_tokens=M)])
check("a resumed agent reports its replacement subtotal", ["claude", "--session", "sub1"],
      "~$20.00 · 9 min active")

copied = [dict(entry, sessionId="two") for entry in (prompt(0), answer(10, "a", output_tokens=M))]
write(claude / "five.jsonl", copied + [dict(entry, sessionId="five") for entry in (
    prompt(40), answer(42, "n", output_tokens=M))])
check("claude: a forked session leaves out the history it copied", ["claude", "--session", "five"], "~$20.00 · 2 min active")
write(claude / "six.jsonl", [prompt(0), answer(3, "a", output_tokens=M, speed="fast")])
check("claude: fast mode has no known price", ["claude", "--session", "six"], "No price for m-big (fast) · 3 min active")

work = home / "work"
work.mkdir()
folder = home / ".claude/projects" / re.sub(r"[^A-Za-z0-9]", "-", os.path.realpath(work))
write(folder / "old.jsonl", [prompt(0), answer(5, "a", output_tokens=M)])
check("claude: an older session of this folder isn't taken for the running one", ["claude"], "is not running now", code=1, cwd=work)
write(folder / "now.jsonl", [prompt(50), answer(55, "a", output_tokens=M)])
check("claude: the running session of this folder", ["claude"], "~$20.00 · 5 min active", cwd=work)

kept = cache / "soloagenticdev-prices.json"
one = ["claude", "--session", "two", "--alone"]
check("prices: none without a network", one, "No price for m-big · 10 min active", own_prices=False)
for text in ('{"anthropic": {"mod', "[]"):
    kept.write_text(text)
    check(f"prices: a broken kept file {text!r}", one, "No price for m-big · 10 min active", own_prices=False)
kept.write_text(prices.read_text())
check("prices: a fresh kept file", one, "~$20.00 · 10 min active", own_prices=False)
os.utime(kept, (base - 3 * 86400,) * 2)
check("prices: an old kept file without a network", one, "~$20.00 · 10 min active", own_prices=False)


def event(minute, type, **payload):
    return {"type": "event_msg", "timestamp": at(minute), "payload": {"type": type, **payload}}


def count(minute, total, input, cached, output):
    return event(minute, "token_count", info={"total_token_usage": {"total_tokens": total}, "last_token_usage": {
        "input_tokens": input, "cached_input_tokens": cached, "output_tokens": output}})


def meta(id, **more):
    return {"type": "session_meta", "timestamp": at(0), "payload": {"id": id, "cwd": str(home), **more}}


turn = {"type": "turn_context", "timestamp": at(0), "payload": {"model": "m-codex"}}
sessions = home / ".codex/sessions/2027"
write(sessions / "main.jsonl", [meta("main"), event(0, "task_started"), turn, count(1, 1, M, M // 2, M // 10),  # 1.55
                                count(1, 1, M, M // 2, M // 10), event(4, "task_complete"),
                                event(50, "task_started"), count(51, 2, 2 * M, 0, 0)])                          # 4, long
write(sessions / "child.jsonl", [meta("child", parent_thread_id="main"), event(2, "task_started"), turn,
                                 count(3, 1, M, 0, 0), event(6, "task_complete")])                             # 1
check("codex: repeated counts, long context and subagents", ["codex"], "~$6.55 · 7 min active")

db = home / ".local/share/opencode/opencode.db"
db.parent.mkdir(parents=True)
con = sqlite3.connect(db)
con.execute("create table session_v2 (id, parent_id, directory, time_updated)")
con.execute("create table session_message (session_id, type, data)")
con.executemany("insert into session_v2 values (?,?,?,?)",
                [("ses_a", None, str(home), 2), ("ses_b", "ses_a", str(home), 3), ("ses_c", None, "/elsewhere", 9)])
for session, start, tokens in (("ses_a", 0, {"input": M, "output": M // 2, "reasoning": M // 2, "cache": {"read": M}}),
                               ("ses_b", 1, {"input": M}), ("ses_c", 0, {"input": 9 * M})):
    con.execute("insert into session_message values (?, 'assistant', ?)", (session, json.dumps(
        {"time": {"created": (base + (50 + start) * 60) * 1000, "completed": (base + (55 + start) * 60) * 1000}, "model": {"id": "m-big"}, "tokens": tokens})))
con.commit(); con.close()
check("opencode: this folder's session, reasoning, maker's price", ["opencode"], "~$28.40 · 6 min active")
check("opencode: a session by ID", ["opencode", "--session", "ses_c"], "~$36.00 · 5 min active")
print(f"{passed} passed, {failed} failed")
sys.exit(failed > 0)
PY
