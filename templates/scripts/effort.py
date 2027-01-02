#!/usr/bin/env python3
"""Prints what an agent session cost, for its signature: `~$0.85 · 25 min active`.

    python scripts/effort.py claude|codex|opencode [--session ID] [--since WHEN] [--until WHEN] [--alone]

Without --session it takes the running session where the tool names it, or else the newest session
of this folder, if that was active in the last half hour. ID may be the start of an ID, also of a
subagent. WHEN is a time such as 2027-01-02T14:30 (local) or an age such as 90m or 3h. Subagents
count with the session that started them, unless --alone leaves them out.

Run it from the main session. In a subagent, the tool names the session that started it, so the
result would be that whole session.

The dollars are what the tokens would cost at the API's list price, not what a subscription charges.
Prices come from https://models.dev/api.json, kept for a day in the temp folder. The script sends
nothing about the session. It reads only local records, and needs Python 3.9 and no packages.
"""
import argparse
import json
import os
import re
import sqlite3
import sys
import tempfile
import time
import urllib.request
from collections import defaultdict
from datetime import datetime
from pathlib import Path

PRICES_URL = "https://models.dev/api.json"
# The maker's own price comes first, so one model costs the same in every tool.
PROVIDERS = ["anthropic", "openai", "deepseek", "google", "xai", "opencode-go", "opencode"]


class Call:
    """One request to a model. `new`, `cached`, `write` and `write_1h` are input tokens."""

    def __init__(self, at, model, new=0, cached=0, write=0, write_1h=0, out=0):
        self.at, self.model, self.new, self.cached = at, model, new, cached
        self.write, self.write_1h, self.out = write, write_1h, out


def seconds(stamp):
    return datetime.fromisoformat(stamp.replace("Z", "+00:00")).timestamp()


def read_lines(path):
    with open(path, encoding="utf-8", errors="replace") as file:
        for line in file:
            try:
                yield json.loads(line)
            except ValueError:
                continue  # the last line may still be being written


def same_folder(a, b):
    return os.path.normcase(os.path.realpath(a)) == os.path.normcase(os.path.realpath(b))


def data_folder(variable, default):
    return Path(os.environ.get(variable) or Path.home() / default)


def newest(paths):
    return sorted(paths, key=lambda path: path.stat().st_mtime, reverse=True)


# Each reader returns (session ID, calls, spans, guessed). A span is a (start, end) the agent was
# working. `guessed` says that the folder, not an ID, led to the session.


def read_claude(session, alone):
    root = data_folder("CLAUDE_CONFIG_DIR", ".claude") / "projects"
    session = session or os.environ.get("CLAUDE_CODE_SESSION_ID")
    if session:
        files = newest(list(root.glob(f"*/{session}*.jsonl"))
                       + list(root.glob(f"*/*/subagents/**/agent-{session.removeprefix('agent-')}*.jsonl")))
    else:
        folder = re.sub(r"[^A-Za-z0-9]", "-", os.getcwd())
        files = newest(root.glob(f"{folder}/*.jsonl"))
    if not files:
        return None
    main = files[0]
    calls, spans = {}, []
    helpers = [] if alone else (main.parent / main.stem / "subagents").rglob("*.jsonl")
    for path in [main, *helpers]:
        last, asked = None, set()
        for entry in read_lines(path):
            if "timestamp" not in entry or entry.get("type") not in ("user", "assistant"):
                continue
            # A forked or resumed session starts with a copy of the one before, under its old ID.
            if path == main and "subagents" not in main.parts and entry.get("sessionId", main.stem) != main.stem:
                continue
            at = seconds(entry["timestamp"])
            message = entry.get("message") or {}
            content = message.get("content")
            blocks = [b for b in content if isinstance(b, dict)] if isinstance(content, list) else []
            results = [b for b in blocks if b.get("type") == "tool_result"]
            # Time before a prompt, or before the reply to a question or a plan, is spent waiting.
            waited = entry["type"] == "user" and (
                not results or any(b.get("tool_use_id") in asked for b in results))
            if last is not None and at > last and not waited:
                spans.append((last, at))
            last = at
            asked |= {b.get("id") for b in blocks if b.get("name") in ("AskUserQuestion", "ExitPlanMode")}
            usage = message.get("usage")
            if entry["type"] == "assistant" and usage and message.get("model") != "<synthetic>":
                write = usage.get("cache_creation_input_tokens") or 0
                long = (usage.get("cache_creation") or {}).get("ephemeral_1h_input_tokens") or 0
                # One message spans several lines; the last one holds its final count.
                fast = " (fast)" if usage.get("speed") == "fast" else ""  # has a price of its own
                calls[message["id"]] = Call(
                    at, message["model"] + fast, usage.get("input_tokens") or 0,
                    usage.get("cache_read_input_tokens") or 0, write - long, long,
                    usage.get("output_tokens") or 0)
    return main.stem, list(calls.values()), spans, not session


def read_codex(session, alone):
    files = newest((data_folder("CODEX_HOME", ".codex") / "sessions").rglob("*.jsonl"))
    session = session or os.environ.get("CODEX_THREAD_ID")
    metas = {}
    for path in files:
        first = next(read_lines(path), {})
        if first.get("type") == "session_meta":
            metas[path] = first["payload"]
    main = next((path for path, meta in metas.items() if (
        meta["id"].startswith(session) if session
        else not meta.get("parent_thread_id") and same_folder(meta.get("cwd", ""), os.getcwd()))), None)
    if not main:
        return None
    family = {metas[main]["id"]}
    while not alone:
        children = {m["id"] for m in metas.values() if m.get("parent_thread_id") in family} - family
        if not children:
            break
        family |= children
    calls, spans = [], []
    for path, meta in metas.items():
        if meta["id"] not in family:
            continue
        model, started, at, total = "unknown", None, None, None
        for entry in read_lines(path):
            payload = entry.get("payload")
            if not isinstance(payload, dict) or "timestamp" not in entry:
                continue
            at, kind = seconds(entry["timestamp"]), payload.get("type")
            if entry["type"] == "turn_context":
                model = payload.get("model", model)
            elif kind == "task_started":
                started = at
            elif kind in ("task_complete", "turn_aborted") and started is not None:
                spans.append((started, at))
                started = None
            elif kind == "token_count" and payload.get("info"):
                info = payload["info"]
                if info.get("total_token_usage") == total:
                    continue  # the same call, reported again
                total, use = info.get("total_token_usage"), info["last_token_usage"]
                cached, write = use.get("cached_input_tokens", 0), use.get("cache_write_input_tokens", 0)
                calls.append(Call(at, model, max(0, use["input_tokens"] - cached - write), cached,
                                  write, 0, use["output_tokens"]))
        if started is not None:
            spans.append((started, at))
    return metas[main]["id"], calls, spans, not session


def read_opencode(session, alone):
    path = data_folder("XDG_DATA_HOME", ".local/share") / "opencode" / "opencode.db"
    if not path.exists():
        return None
    db = sqlite3.connect(f"{path.as_uri()}?mode=ro", uri=True)
    rows = db.execute("select id, parent_id, directory from session_v2 order by time_updated desc").fetchall()
    main = next((row[0] for row in rows if (
        row[0].startswith(session) if session
        else not row[1] and same_folder(row[2] or "", os.getcwd()))), None)
    if not main:
        return None
    family = {main}
    while not alone:
        children = {row[0] for row in rows if row[1] in family} - family
        if not children:
            break
        family |= children
    calls, spans = [], []
    for one in family:
        for (data,) in db.execute(
                "select data from session_message where session_id = ? and type = 'assistant'", (one,)):
            entry = json.loads(data)
            tokens, when = entry.get("tokens"), entry.get("time") or {}
            if when.get("created") and when.get("completed"):
                spans.append((when["created"] / 1000, when["completed"] / 1000))
            if tokens:
                cache = tokens.get("cache") or {}
                calls.append(Call(when["created"] / 1000, entry["model"]["id"], tokens.get("input", 0),
                                  cache.get("read", 0), cache.get("write", 0), 0,
                                  tokens.get("output", 0) + tokens.get("reasoning", 0)))
    return main, calls, spans, not session


READERS = {"claude": read_claude, "codex": read_codex, "opencode": read_opencode}


def parse_prices(text):
    prices = json.loads(text)
    if not isinstance(prices, dict) or not isinstance(prices.get("anthropic"), dict):
        raise ValueError("not a price list")
    return prices


def load_prices(path):
    if path:
        return parse_prices(Path(path).read_text(encoding="utf-8"))
    kept = Path(tempfile.gettempdir()) / "soloagenticdev-prices.json"
    try:
        old, age = parse_prices(kept.read_text(encoding="utf-8")), time.time() - kept.stat().st_mtime
    except (OSError, ValueError):
        old, age = None, None
    if old and age < 86400:
        return old
    try:
        request = urllib.request.Request(PRICES_URL, headers={"User-Agent": "effort-script"})
        with urllib.request.urlopen(request, timeout=20) as response:
            text = response.read().decode("utf-8")
        prices = parse_prices(text)
    except (OSError, ValueError) as error:
        if old:
            print(f"Prices are {age / 86400:.0f} days old: {error}", file=sys.stderr)
            return old
        print(f"No prices: {error}", file=sys.stderr)
        return {}
    try:
        part = kept.with_suffix(f".{os.getpid()}")
        part.write_text(text, encoding="utf-8")
        part.replace(kept)
    except OSError:
        pass  # the prices still serve this run
    return prices


def price_of(model, prices):
    name = re.sub(r"\[.*\]$|-\d{8}$", "", model)
    for provider in PROVIDERS:
        cost = ((prices.get(provider) or {}).get("models") or {}).get(name, {}).get("cost")
        if cost:
            return cost
    return None


def dollars(call, cost):
    size = call.new + call.cached + call.write + call.write_1h
    for tier in sorted(cost.get("tiers", []), key=lambda t: t["tier"]["size"]):
        if tier["tier"].get("type") == "context" and size > tier["tier"]["size"]:
            cost = tier
    new = cost["input"]
    return (call.new * new + call.cached * cost.get("cache_read", new)
            + call.write * cost.get("cache_write", new)
            + call.write_1h * 2 * new  # Anthropic charges twice the input price for an hour
            + call.out * cost["output"]) / 1e6


def active_minutes(spans):
    """Overlapping work, such as subagents side by side, counts once."""
    total, end = 0, float("-inf")
    for start, stop in sorted(spans):
        total += max(0, stop - max(start, end))
        end = max(end, stop)
    return total / 60


def moment(text):
    age = re.fullmatch(r"(\d+)([mhd])", text)
    if age:
        return time.time() - int(age[1]) * {"m": 60, "h": 3600, "d": 86400}[age[2]]
    try:
        return datetime.fromisoformat(text.replace("Z", "+00:00")).timestamp()
    except ValueError:
        raise argparse.ArgumentTypeError(f"{text!r} is neither a time nor an age such as 90m")


def main():
    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(encoding="utf-8")
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("tool", choices=READERS)
    parser.add_argument("--session", help="a session or subagent ID, or its start")
    parser.add_argument("--since", type=moment, default=float("-inf"))
    parser.add_argument("--until", type=moment, default=float("inf"))
    parser.add_argument("--alone", action="store_true", help="leave out the subagents")
    parser.add_argument("--prices", help="a local copy of the price file")
    args = parser.parse_args()

    found = READERS[args.tool](args.session, args.alone)
    if not found:
        sys.exit(f"No {args.tool} session found. Pass --session, or run this in the session's folder.")
    session, calls, spans, guessed = found
    latest = max([c.at for c in calls] + [end for _, end in spans], default=0)
    if guessed and time.time() - latest > 1800:
        sys.exit(f"The newest {args.tool} session of this folder, {session}, is not running now. "
                 "Pass --session with that ID if it is the right one.")
    calls = [c for c in calls if args.since <= c.at <= args.until]
    spans = [(max(a, args.since), min(b, args.until)) for a, b in spans
             if b > args.since and a < args.until]
    if not calls:
        sys.exit(f"Session {session} has no model calls in that time.")

    prices = load_prices(args.prices)
    models = defaultdict(list)
    for call in calls:
        models[call.model].append(call)
    total, missing, rows = 0, [], []
    for model, group in sorted(models.items()):
        cost = price_of(model, prices)
        spent = sum(dollars(c, cost) for c in group) if cost else None
        if cost:
            total += spent
        else:
            missing.append(model)
        rows.append((model, len(group), sum(c.new + c.write + c.write_1h for c in group),
                     sum(c.cached for c in group), sum(c.out for c in group), spent))

    minutes = f"{max(1, round(active_minutes(spans)))} min active"
    # A total without some of its models must not look like the whole cost.
    note = f" without {', '.join(missing)}" if missing else ""
    if len(missing) == len(rows):
        print(f"No price for {', '.join(missing)} · {minutes}")
    else:
        print(f"~${total:.2f}{note} · {minutes}")
    print(f"\n{args.tool} session {session}")
    print(f"{'model':<24}{'calls':>7}{'new in':>12}{'cached in':>14}{'out':>11}{'dollars':>10}")
    for model, count, new, cached, out, spent in rows:
        shown = "no price" if spent is None else f"{spent:.2f}"
        print(f"{model:<24}{count:>7}{new:>12,}{cached:>14,}{out:>11,}{shown:>10}")


if __name__ == "__main__":
    main()
