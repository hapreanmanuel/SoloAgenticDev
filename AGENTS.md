# SoloAgenticDev

A workflow for one developer building software with coding agents, and the Claude Code plugin that
delivers it. Purpose and the loop: [README.md](README.md). How each step runs: [guide/](guide/).
Principles: [docs/principles.md](docs/principles.md).

## Build and test

`bash tests/run.sh` runs the tests for the two CI check templates.

## Conventions

- One branch and pull request per change, merged with a squash merge.
- Documents follow the writing rules in [guide/writing.md](guide/writing.md).
- Each fact has one home. Skills, agents and hooks link to the README, the guide and the
  principles instead of restating them.
- The role texts in `templates/roles/` are the one home of the build roles' steps, because other
  agent tools read them without the README or the guide.
- Every check under `templates/` has tests in `tests/`.
- Plugin content stays general so it can be shared. Anything specific to one developer (names,
  projects, branch names, preferences) belongs in that developer's own settings or in the
  project's own documents.
- Changes to the workflow are discussed and agreed with the developer before they are written.

## How the workflow applies to this repo

This repo follows the workflow's structural rules: the writing rules, file naming, one home per
fact, `AGENTS.md` with `CLAUDE.md` importing it, and tested checks. It does not use task files,
build roles, cycles or a `docs/decisions.md`, because it is mostly documentation, with no boundary
a test writer can test. Issues labeled `idea` or `finding` and pull requests stand in for tasks,
and [docs/origins.md](docs/origins.md) keeps the reasons behind ideas. The gap this leaves in the
workflow is [finding #40](https://github.com/hapreanmanuel/SoloAgenticDev/issues/40).

## Framework sessions

A session on the workflow starts by listing open `finding` issues labeled `triage`, and open
`idea` issues. Triage each finding: accept it, so it becomes an `idea` or a change; decline it with
a reason and the `wontfix` label; or merge it into an existing issue with the `duplicate` label.
Then remove the `triage` label.
