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
