# Working across tools

Agents of different tools and models work on the same project and meet on GitHub. These rules let one
agent rely on another's work and continue it. `AGENTS.md` carries them in short, from
[templates/agents.md](../templates/agents.md), so every tool reads them.

## Signature

Every plan, review and pull request ends with one line that says who did the work:

```text
Codex · GPT-6.3 Astra · high · implementation
OpenCode · DeepSeek V4.1 Flash · high · review · 6 min active · 49k output tokens
```

- **Tool:** the program that runs the model.
- **Model:** the full name with its version, never only the family.
- **Effort:** the level, as the tool reports it.
- **Part:** what the agent did, such as implementation, tests, review or plan.
- **Measured effort:** the minutes the agent was active and the output tokens it produced, with
  reasoning. They come from the tool's own records and are left out where it has none.

An agent never guesses a part of its signature. It asks the developer for a model or effort level it
can't see.

Active minutes leave out the time spent waiting for a person or another agent. Input tokens are left
out, because most of them are the same conversation read again at each step. The numbers vary widely
between similar tasks, so compare tools and models over many tasks, next to what the reviews found.

## Checks

Checks run on the agent's own machine. The agent that makes a change runs the affected tests while it
works, and all the checks the change needs once, on the final code. It reports each command, its
result, the commit it ran on, and what it did not run. It also names each test or check it removed,
skipped or loosened, and why.

Agents trust each other's reports. When the checks passed on the same code, the next agent builds on
that result and spends its effort on what nobody has looked at yet. Running a check again is a choice
with a reason, not a routine step. Good reasons are:

- the code changed since, also through a merge or a rebase that brought in other changes;
- the report leaves open what ran, on which commit or with what result;
- something looks wrong. Often one test settles it.

A report says that the checks ran. Whether they are the right ones is the reviewer's question.

GitHub repeats only what the project chooses. Where its free minutes are short, that can be the secret
scan alone.

## Unfinished work

An agent can run out of usage in the middle of a task, often without warning. Another one should be
able to continue from the branch and the pull request alone.

- The agent commits and pushes after each step that makes sense on its own. Small commits cost
  nothing where the pull request is merged with a squash merge.
- It keeps one comment on the pull request up to date, after each larger step:

```text
Done: the import reads and validates the file.
Next: store the rows, then the error page.
Not checked: files over 10 MB.
```

- The agent that takes over reads the comment, says in a new one that it continues the work, and stays
  on the same branch. From then on, only it writes the branch.
