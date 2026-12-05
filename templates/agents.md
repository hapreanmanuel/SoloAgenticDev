# Project name

<!-- One line: what the project is. Objectives and Out of scope: README.md. These instructions are
     for every agent tool that works here. Instructions for one tool go in that tool's own file,
     such as CLAUDE.md. -->

## Build and test

<!-- Commands to build the project and run its checks. -->

## Run

<!-- Commands to run the project locally. -->

## Conventions

<!-- Project-specific rules and the check that enforces each, where one exists. These come before
     the guidelines in docs/roles/. Worth deciding early:
     - Package structure, naming, error handling and logging.
     - Test style, and the formatter and static analysis, if any.
     - Optional checks, such as mutation testing, which shows whether the tests catch a changed
       behavior. -->

- Review size: about 400 changed lines of production code per task, plus its tests.

## Tasks

Work is split into task files in `tasks/`, with the build order in `tasks/order.md`. A task file's
status and its `test writer:` and `implementer:` fields say what it needs next and who takes it. To
write a task's acceptance tests, follow `docs/roles/test-writer.md`. To implement a task, follow
`docs/roles/implementer.md`.

## Documents

<!-- Links to docs/decisions.md and the other project documents. -->
