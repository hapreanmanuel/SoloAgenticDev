---
name: workflow
description: The project's working method. Use whenever work on this project is shaped, planned, built or reviewed, and when the developer asks what to do next or what state the project is in.
when_to_use: New feature or release ideas, discussing goals or decisions, writing or refining tasks, picking up the next task, working on a task, reviewing a pull request, a task that came back wrong, "what's next", "where are we".
---

# Workflow

This project follows SoloClaudeStyle. Read these before acting, and follow them:

- `${CLAUDE_PLUGIN_ROOT}/README.md`: pillars, loop, terms, project documents, files, task statuses,
  Definitions of Ready and Done, misses.
- `${CLAUDE_PLUGIN_ROOT}/docs/principles.md`: the ground rules.

Templates for every project file are in `${CLAUDE_PLUGIN_ROOT}/templates/`. New project files start
from them and keep their headings.

## Finding the current step

Read the project's `README.md`, `CLAUDE.md`, `docs/` and `tasks/`, then:

| Project state | Step |
|---|---|
| No goal and non-goals in the README, no `docs/decisions.md`, or the developer brings new work | Discovery |
| Draft tasks, or decided work not yet split into tasks | Planning |
| Ready tasks whose dependencies are Done | Build |
| Tasks in Waiting or Review | Tell the developer what waits on them |

Say which step applies and why, then work in it. When the developer asks for something that skips a
step, name the gap and propose the missing step instead of skipping it silently.

## Build

For each task you build, unless it is marked Developer:

1. Create the task's feature branch and set the task to In progress.
2. Start the `soloclaudestyle:test-writer` agent with the task file path. If the task sets
   `test model`, pass that model when you start the agent.
3. When its tests are committed, start the `soloclaudestyle:implementer` agent with the task file
   path.
4. Relay what either agent reports: a blocking question, a Guided plan to approve, or the pull
   request. Set the task to Waiting or Review to match.

When the developer answers a blocking question, write the answer and its cause under the question
in the task file. Then resume from the fix the README's Misses section gives for that cause:

- unclear task: fix the criterion with the developer, then start a fresh test writer and a fresh
  implementer;
- wrong test: start a fresh test writer, then a fresh implementer;
- wrong implementation, or any other answer: start a fresh implementer.

Do the task's work only through these agents, so the main session stays small.
