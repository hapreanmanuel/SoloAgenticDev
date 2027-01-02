# Working across tools

Agents of different tools and models work on the same project and meet on GitHub. These rules let
one agent rely on another's work and continue it. `AGENTS.md` carries them in short, from
[templates/agents.md](../templates/agents.md), so every tool reads them.

## Signature

Every plan, review and pull request ends with one line that says who did the work:

```text
Codex · GPT-6.3 Astra · high · implementation
OpenCode · DeepSeek V4.1 Flash · high · review · ~$0.12 · 6 min active
```

- **Tool:** the program that runs the model.
- **Model:** the full name with its version, never only the family.
- **Effort:** the level, as the tool reports it, left out where the tool has none.
- **Part:** what the agent did, such as implementation, tests, review or plan.
- **Cost:** what the work's tokens would cost at the API's list price, and the minutes the agent was
  active. They come from [scripts/effort.py](../templates/scripts/effort.py), never from an
  estimate, and are left out where the script can't read the tool's records.

An agent never guesses a part of its signature. For a model or effort level it can't see, it uses
what it was started with, or asks the developer. Where it can't ask, it writes `effort unknown`.

The dollars put the model, the effort level and the size of the work in one number that means the
same in every tool. They are not what a subscription charges, and they say nothing about the quota
left. Active minutes leave out the time spent waiting for a person.

- The script counts a whole session with its subagents. For a session that did other work too, pass
  `--since` with the time this work started.
- Whoever started a subagent measures it with `--session <ID> --alone`. Use `--alone` for its parent too.
- Keep one subtotal per session on the pull request. Replace it after each stop or fix.
  Keep the same start time for that work. A resumed session includes its earlier calls.
- Mark the total partial whenever a price is missing. Name each unpriced model.
- The cost of a change is the sum over its pull request: tests, code, reviews and fixes. Each
  agent counts once: on its own, or within the session that started it. A cheap
  build that needs three reviews isn't cheap.
- Similar tasks vary widely, so compare tools and models over many of them, next to what the reviews
  found. An unusually high cost is worth a look: the script's table shows whether it went to new
  input, to output, or to a long conversation read again at each step (cached input).

## Checks

Checks run on the agent's own machine. The agent that makes a change runs the affected tests while
it works, and all project checks once, on the final code. `AGENTS.md` can name the checks that a
part of the project needs, so a change runs only those. The agent reports each command, its result,
the commit it ran on, and what it did not run. It also names each test or check it removed, skipped
or loosened, and why.

Agents trust each other's reports. When the checks passed on the same code, the next agent builds on
that result and spends its effort on what nobody has looked at yet. Running a check again is a
choice with a reason, not a routine step. Good reasons are:

- the code changed since, also through a merge or a rebase that brought in other changes;
- the report leaves open what ran, on which commit or with what result;
- something looks wrong. Often one test settles it.

A report says that the checks ran. Whether they are the right ones is the reviewer's question.

GitHub repeats only what the project chooses, and `AGENTS.md` says what that is. Where its free
minutes are short, that can be the secret scan alone. The agent then runs the other checks itself,
also the acceptance test check and the decisions check.

## Unfinished work

An agent can run out of usage in the middle of a task, often without warning. Another one should be
able to continue from the branch and the pull request alone.

- Work on a branch starts with a draft pull request that says what was asked, such as a link to the
  task or a chore's brief.
- The agent commits and pushes after each step that makes sense on its own. Small commits cost
  nothing where the pull request is merged with a squash merge. A test writer names each of them
  `Acceptance tests for task NNN`, as the acceptance test check requires.
- It keeps one comment on the pull request up to date, after each larger step:

```text
Done: the import reads and validates the file.
Next: store the rows, then the error page.
Not checked: files over 10 MB.
```

- The developer decides that another agent takes over, because a silent agent may still be working.
  The new one reads the comments, says in a new one that it continues the work, and stays on the
  same branch. From then on, only it writes the branch.
- An agent that resumes after a pause fetches and reads the comments first. When another one took
  over, it stops and reports.
- On the same machine, the first agent's worktree still holds the branch. The new agent continues in
  that folder, where unpushed work may also be, or in a clone of its own.

Work that goes straight to the main branch, such as a hub's documents, has no pull request. There
the agent commits and pushes each finished piece, and leaves what is next in the documents or an
issue.
