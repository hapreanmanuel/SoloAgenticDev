# Project name

<!-- One line: what the project is. Objectives and Out of scope: README.md. These instructions are
     for every agent tool that works here. Instructions for one tool go in that tool's own file,
     such as CLAUDE.md. -->

## Build and test

<!-- Commands to build the project and run its checks, including every CI check that can run
     locally, such as `bash .github/checks/decisions-check.sh`. -->

## Run

<!-- Commands to run the project locally. -->

## Conventions

<!-- Project-specific rules and the check that enforces each, where one exists. These come before
     the guidelines in docs/roles/. Write each one so an agent of any tool can follow it without
     asking: rules kept in one tool's own memory don't reach the others. Worth deciding early:
     - How work reaches the main branch: branch names, pull requests, who merges and how.
     - Commit trailers, such as Signed-off-by.
     - Package structure, naming, error handling and logging.
     - Test style, and the formatter and static analysis, if any.
     - Optional checks, such as mutation testing, which shows whether the tests catch a changed
       behavior. -->

- Review size: about 400 changed lines of production code per task, plus its tests.

## Working across tools

- End every plan, review and pull request with a signature: tool · full model name and version ·
  effort level · part played, such as `Codex · GPT-6.3 Astra · high · implementation`. Never guess
  the model or effort level: use what you were started with, or ask the developer. Add the cost
  and active minutes that `python scripts/effort.py <tool>` prints, where it knows your tool
  (`claude`, `codex`, `opencode`). If this session did other work too, pass `--since` with the time
  this work started. For agents measured separately, use `--alone` on each session, including the parent.
  Replace each session's subtotal after a resume. Mark the total partial and name any unpriced models.
- Run the affected tests while you work, and all project checks once, on the final code.
  Report each command, its result, the commit, and what you did not run. Name each test or check you
  removed, skipped or loosened, and why.
- Trust the checks another agent reported as passed on the same code, and build on them. Run one
  again when you have a reason, such as changed code, an incomplete report or something that looks
  wrong.
- Start work on a branch with a draft pull request that says what was asked. Commit and push after
  each step that makes sense on its own. Keep one comment on the pull request with what is done,
  what is next and what is not checked, so another tool can take over.
- Take over another agent's work only when the developer says so. Read the pull request's comments,
  say in a new one that you continue, and stay on the same branch. From then on, only you write it.
- When you resume after a pause, fetch and read the comments first. If another agent took over, stop
  and report.

## Risk

The risk level of the work says how it is tested and reviewed. Work takes the level of its riskiest
part. Stop and report when it turns out riskier than its level.

- **High** (money, security, personal data, contracts, the data model, anything hard to undo): a
  separate agent writes the acceptance tests before the code, and another model reviews the change.
- **Normal** (other behavior): write the tests with the code, for what matters. A fresh agent
  reviews the change, unless the developer skips that.
- **Feel** (look, animation, sound, wording, prototypes): one test shows that it starts. The
  developer tries it.

## Tasks

<!-- Keep what the project uses: task files, issues or both; cycles or not. -->

Single pieces of work are issues labeled `ready`. Claim one with an empty commit on a new branch and
a draft pull request that says `Closes #N`; an open one means another agent holds it. Its
description holds the plan, the questions and the evidence.

Work planned ahead is split into task files in `tasks/`, with the build order in `tasks/order.md`.
The project uses cycles: build roles start only on a task in the current cycle. A task is claimed
with a draft pull request before any work, and only the role that holds a task writes its branch. A
task file's Status, Test writer and Implementer fields say what it needs next and who takes it. Role
fields name the agent tool and its model, such as `claude/opus-5.5` or `codex/gpt-6.2-astra`, or
`developer`. The tools are: <!-- one name per agent tool, such as claude, codex -->. To write a
task's acceptance tests, follow `docs/roles/test-writer.md`. To implement a task, follow
`docs/roles/implementer.md`. To review a finished task or chore, follow `docs/roles/reviewer.md`.

To act as the navigator in a tool without the SoloAgenticDev plugin, follow
[its workflow skill](https://github.com/hapreanmanuel/SoloAgenticDev/blob/main/skills/workflow/SKILL.md).
Read `${CLAUDE_PLUGIN_ROOT}` in it as that repository, and skip the steps marked for Claude Code.

## Hub

<!-- The hub's repository, as owner/name. Intake issues go there. -->

## Documents

<!-- Links to docs/decisions.md and the other project documents. -->
