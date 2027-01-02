# Project files

## Project documents

Every project has:

- `README.md`: What the project is, its objectives and what is out of scope in the first lines, and
  links to the other documents. Reader: developer, first.
- `AGENTS.md`: How to build, test and run, the conventions, how to take a build role, and links to
  the other documents. Reader: agents of every tool, first.
- `CLAUDE.md`: An import of `AGENTS.md`, then only what is specific to Claude. Reader: Claude.
- `docs/decisions.md`: An index of the decisions grouped by area, one summary line each, then one
  entry per decision from [templates/decision.md](../templates/decision.md): status, context,
  decision drivers, options weighed against them, the chosen option and why, its consequences and
  the cost of reversing it, and its sources. Reader: both.

A hub has the same documents. Its README starts with the product idea in one line, and proposes
the sections Ambitions, Goals, Non-goals, Projects with their repositories, and Documents, from
[templates/hub-readme.md](../templates/hub-readme.md). The hub adapts them to the product. Its
`AGENTS.md` states that the folder is a hub. The hub chooses its other documents, such as a product
map or a go-live plan.

Discovery adds the other documents the project needs, such as requirements, architecture, a
contract or a data model. The project chooses their headings. Before writing a new kind of
document, the navigator looks for published examples of that document type and borrows the
structure that works. The pull request that adds the document cites them. Each document holds one
kind of fact, and the README and `AGENTS.md` link to it. Each fact lives in one document and the
others link to it. Where a checkable format exists, such as OpenAPI or JSON Schema, the document
uses it, so the agreement can be tested.

When a project has more than one part, such as a server and a client, discovery suggests an
architecture overview, `docs/architecture.md`. It starts in the first round of discovery, before
the decisions on data and technology, and grows with each round of discovery. Its diagrams show
the parts and the main flows. Each part and flow links to the decisions that shape it, and the
decisions don't repeat the diagrams. The project picks its diagrams and headings, or skips the
overview.

[templates/](../templates) holds only the files the loop needs to run. They change through use: a
gap found in a project becomes a change to the template.

## Files

```text
README.md
AGENTS.md
CLAUDE.md
docs/
  decisions.md
  architecture.md         only the documents discovery chose
  roles/
    test-writer.md        the role texts, copied from the templates
    implementer.md
    reviewer.md
.github/workflows/
  acceptance-tests.yml    the acceptance test check
  decisions-check.yml     the decisions check
.github/checks/
  acceptance-tests.sh     the acceptance test check's script, which also runs locally
  decisions-check.sh      the decisions check's script
scripts/
  effort.py               prints the cost of a session for its signature
tasks/
  order.md                the build order of open tasks, and the current cycle if there is one
  import-users.md         a Draft, not yet numbered
  014-export-to-csv.md    open tasks
  done/
    001-project-setup.md  archived tasks
```

- Each document keeps one file name for its whole life, and the README and `AGENTS.md` link to it,
  so every agent finds it without searching.
- Project files never name a folder on one machine. Machine-local settings go in the git-ignored
  `.claude/settings.local.json`.
- File and folder names are lowercase English nouns in kebab-case, ending in `.md`. `README.md`,
  `AGENTS.md` and `CLAUDE.md` keep the names their tools expect.
- A document that outgrows one file becomes a folder with the same name, for example
  `docs/architecture/`, with a `README.md` as its entry point.
- Machine-checkable files keep the names their tools expect, such as `openapi.yaml` or
  `*.schema.json`, and are linked from the document they belong to.
- A task file is named `NNN-short-name.md`: a three-digit number, then two to five words from its
  title. Numbers run across `tasks/` and `tasks/done/` and are never reused.
- A Draft task file has no number yet: `short-name.md`. Planning adds the next number when the task
  becomes Ready, so agents working in parallel never pick the same one.

- Decision IDs, anchors and stubs follow [Decision records](decision-records.md#ids-and-anchors).

- Templates are named after the document type they produce, in lowercase: `templates/readme.md`
  produces `README.md`, `templates/hub-readme.md` a hub's `README.md`, `templates/task.md` a task
  file.
- An acceptance test's name starts with the task number and the criterion ID, in the language's
  own naming style: `012-C1 rejects an empty name`, `test_012_c1_rejects_empty_name`.
- The framework's own parts (skills, agents) are named after their role, in lowercase kebab-case:
  `workflow`, `test-writer`, `implementer`, `reviewer`.
