# SoloClaudeStyle

A workflow for one developer building software with Claude, packaged as a Claude Code plugin.
Provides a structure to follow and standardized artefacts to manage the lifecycle of each project.

## Purpose

A solo developer working with Claude plays every role at once: product owner, analyst, architect
and QA. Without structure, what was agreed lives in the developer's head and in whatever one
session remembers. New sessions spend their start rebuilding the same understanding, and long
sessions grow costly. When a task is vague, an agent working alone is more likely to fail, or
worse, to produce something that looks right and hides a flaw.

SoloClaudeStyle makes working with Claude more productive. It borrows from Scrum and adapts it to
agentic development. Not every task suits an agent equally: some can be handled alone with high
confidence, others need the developer. Each task is labeled by how much autonomy it can take, so
work that needs a person gets one, and work that doesn't lands right the first time.

## Pillars

**Alignment: a common understanding of goal and scope.** Claude questions the developer until
goals, non-goals and decisions with their trade-offs are settled, and writes the result into the
project's documents. The agreement lives in the project, not in a session, so the developer and
every agent start from the same understanding. Produces: the README's goal and non-goals,
`docs/decisions.md`, and the documents the project needs.

**Breakdown: work split into small, uniformly described tasks.** Each task has a goal, acceptance
criteria and an autonomy label, and is clear enough that an agent can do it from the task file and
the documents alone. Tasks that don't depend on each other can run in parallel. Produces: task files.

**Verification: done is proven, not claimed.** Acceptance criteria become tests written before the
code, and project rules become build and CI checks. Complex tasks can still drift from the
standards over many iterations; the plan's size estimate caps the scope, a miss is retried by a
fresh agent from a clearer task, and the developer reviews what no check covers. Produces: tests,
checks, evidence, a pull request.

## Loop

Each round of new work runs through three steps, one per pillar.

```text
 ┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
 │    Discovery    │────►│    Planning     │────►│      Build      │
 │    alignment    │     │    breakdown    │     │  verification   │
 └─────────────────┘     └─────────────────┘     └─────────────────┘
      ▲     ▲                     ▲                  │    │    │
      │     │                     └─ miss: fix task ─┘    │    │
      │     └───────────── blocking question ─────────────┘    │
      │                                                        │
      │              ┌───────────────────────┐                 │
      └──────────────│   Project documents   │◄──── Done ──────┘
                     └───────────────────────┘
```

| Step | Pillar | Who | Resolves | Ends when |
|---|---|---|---|---|
| Discovery | Alignment | Developer and Claude together | Goals, non-goals, priorities, blocking questions | The decisions are written and no blocking question is open |
| Planning | Breakdown | Developer and Claude together | Definition of Ready, autonomy, order, which tasks run in parallel | The agreed tasks are Ready |
| Build | Verification | Per task, a test writer agent then an implementer agent; the developer reviews and merges | Definition of Done | Every task is Done |

In discovery Claude leads with questions: what the work is for, who it serves, what is out of
scope, which options exist and what each costs. Claude names weak spots and unclear points instead
of filling them in.

The loop has three ways back:

- A **blocking question** during build goes to the developer. The answer often becomes a new
  decision.
- A **miss** at review sends the task back to Ready with a clearer task file, and a fresh agent
  retries it.
- A task that is **Done** updates the project documents and moves to the archive. The next round
  starts from them.

The project documents hold what is true; archived tasks hold what was done.

## Terms

| Term | Meaning |
|---|---|
| Feature | A capability the project gains, described in the project documents and split into tasks |
| Task | One piece of a feature that can be built and checked on its own, recorded in one task file. A code task ends in one pull request |
| Goal | One sentence per task: what it achieves and why |
| Acceptance criteria | Checkable statements that prove a task works |
| Criterion ID | `C1`, `C2` and so on: an acceptance criterion's fixed label within its task. Tests and questions name the criterion by it |
| Autonomy | How far an agent can take a task on its own. **Agent**: checks cover every acceptance criterion; the agent works alone and the developer reviews the pull request. **Guided**: part of the result can't be checked (look and feel, judgment, external systems); the developer approves the plan before code and reviews closely. **Developer**: needs a person (accounts, real-world testing, decisions); an agent helps at most |
| Plan estimate | The number of lines the plan expects to change. If the change grows past twice the estimate, work stops and the task goes to Waiting, so the developer can split it or accept the new size |
| Definition of Ready | The checklist a task meets before work starts |
| Definition of Done | The checklist a task meets before it is accepted |
| Blocking question | An open point about something irreversible, a contract, the data model, scope or money. It stops the task until the developer answers |
| Stated default | Claude's choice on any other open point, written in the task with its reason. The developer can overrule it at review |
| Check | A test, build step or CI job that passes or fails without anyone's judgment |
| Evidence | Output that shows an acceptance criterion holds where no check can: a log, a screenshot, a command's output |
| Acceptance test | A test the test writer derives from an acceptance criterion before any code exists. The implementer approves it before writing code, makes it pass and never changes it |
| Cause | Why a blocking question on a task came up, set by the developer's answer: **unclear task**, **wrong test** or **wrong implementation** |

## Project documents

Every project has:

| Document | Holds | Reader |
|---|---|---|
| `README.md` | What the project is, its goal and non-goals in the first lines, and links to the other documents | Developer, first |
| `CLAUDE.md` | How to build, test and run, the conventions, and links to the other documents | Agents, first |
| `docs/decisions.md` | One entry per decision: context, options, trade-offs, choice, reason | Both |

Discovery adds the documents the project needs:

| Document | Holds | Typical for |
|---|---|---|
| Requirements | Users, use cases, scope | Products with users |
| Architecture | Components, boundaries, data flow, key technology choices | Systems with several parts |
| Contract | APIs, events and formats, in a checkable form such as OpenAPI or JSON Schema | Services, libraries, integrations |
| Data model | Entities, relations, how migrations are made | Data-heavy systems |
| UX flows | Screens, flows, states | Apps with a user interface |
| Glossary | The project's terms and their meaning | Projects with their own terms |
| Operations | Deployment, configuration, environments, actions that can't be undone | Anything deployed |

Each document type has fixed headings, set by its template in [templates/](templates/). Each fact
lives in one document and the others link to it. Where a checkable format exists, the document
uses it, so the agreement can be tested.

## Files

```text
README.md
CLAUDE.md
docs/
  decisions.md
  requirements.md         only the documents discovery chose
  architecture.md
  contract.md
  data-model.md
  ux-flows.md
  glossary.md
  operations.md
.github/workflows/
  acceptance-tests.yml    the acceptance test check
tasks/
  014-export-to-csv.md    open tasks
  done/
    001-project-setup.md  archived tasks
```

- Every document type has one fixed file name, so Claude finds it without searching.
- File and folder names are lowercase English nouns in kebab-case, ending in `.md`. `README.md`
  and `CLAUDE.md` keep the names their tools expect.
- A document that outgrows one file becomes a folder with the same name, for example
  `docs/architecture/`, with a `README.md` as its entry point.
- Machine-checkable files keep the names their tools expect, such as `openapi.yaml` or
  `*.schema.json`, and are linked from the document they belong to.
- A task file is named `NNN-short-name.md`: a three-digit number, then two to five words from its
  title. Numbers run across `tasks/` and `tasks/done/` and are never reused.
- Decisions are numbered the same way inside `docs/decisions.md`. A decision that is replaced keeps
  its number and points to the one that replaces it.
- Templates are named after the document type they produce, in lowercase: `templates/readme.md`
  produces `README.md`, `templates/task.md` a task file.
- An acceptance test's name starts with the task number and the criterion ID, in the language's
  own naming style: `012-C1 rejects an empty name`, `test_012_c1_rejects_empty_name`.
- The framework's own parts (skills, agents) are named after their role, in lowercase kebab-case:
  `workflow`, `test-writer`, `implementer`.

## Writing

Task files and project documents follow five rules, so the developer and every agent read them the
same way:

- **One term, one meaning.** The same word names the same thing every time, with no synonyms.
  Project terms are defined in `docs/glossary.md`.
- **One item per line.** Each instruction, acceptance criterion or plan step gets its own line.
  Steps in order are a numbered list.
- **Active voice.** Each sentence names who does what.
- **Short sentences.** At most 20 words for an instruction, 25 for a description.
- **Certainty as stated.** A hedge stays a hedge: "may have failed" never becomes "failed". This
  matters most in evidence, stated defaults and pull requests.

## Tasks

Each task is one file in `tasks/`, archived to `tasks/done/` once Done (see [Files](#files)). The
number in its name is its identity and its place in the order. Template:
[templates/task.md](templates/task.md).

The first lines of every task file hold its title, feature, goal and autonomy, so one search over
`tasks/done/` lists what has been built, by feature.

### Statuses

| Status | Meaning | Enters when | Leaves when |
|---|---|---|---|
| Draft | Captured, not yet clear | Created in discovery or found during work | It meets the Definition of Ready and the developer agrees, in planning |
| Ready | Clear enough to start | Agreed in planning | An agent starts it, once every task it depends on is Done |
| In progress | Being worked on | The agent starts it | The work is finished, or it needs the developer |
| Waiting | Stopped on the developer | A blocking question is asked, a Guided task's plan needs approval, or the change outgrows its plan estimate | The developer answers, approves or resizes; the task goes back to In progress |
| Review | Finished, waiting for acceptance | The pull request is opened | The developer merges it (Done), or it misses (Ready) |
| Done | Accepted | The pull request that set this status is merged | Never; the file stays in the archive |

The pull request sets the status to Done and moves the task file to `tasks/done/`, so the task
becomes Done and archived exactly when it is merged. Waiting and Review are the tasks that wait on
the developer.

### Build roles

In build, two agents work on each task, one after the other. The agent that writes the code never
writes the tests that judge it.

| Role | Gets | Produces |
|---|---|---|
| Test writer | The task file and the contract document | Failing acceptance tests that cover each criterion and its edge cases, in one commit, listed in the task file; questions on what the criteria don't settle |
| Implementer | The task file, the project documents and the failing tests | A plan, the approval of the tests, code that passes them, its own unit tests, and the pull request |

The implementer works in this order:

1. It writes the plan.
2. It reviews the acceptance tests against the plan and the criteria.
3. It adds its own questions and stated defaults.
4. It stops if a blocking question is open or the task is Guided. Otherwise it records its approval
   of the tests in Evidence and continues.
5. It implements. The acceptance tests stay untouched.

The review approves the tests only when all of these hold:

- Every criterion ID has at least one test.
- Every test belongs to a criterion.
- Tests use only the task's boundary, never internal code.
- Each test asserts what its criterion says, and matches the plan.
- The tests fail because the behaviour is missing.

The test writer runs on a cheaper model, because turning clear acceptance criteria into tests needs
little reasoning. A task that needs more sets its `test model`. The test writer's work ends with
its commit; a later fix to the tests comes from a fresh test writer. The main session only hands
work to the two agents, so it stays small. Tasks marked Developer have no agents.

### Questions

Questions live in the task file's Questions section, each naming its criterion and who wrote it:

```text
- [blocking] C2 (test-writer): Is a blank name the same as a missing one?
  - Answer (developer): Yes.
  - Cause: unclear task
- C3 (implementer): The sort order isn't stated.
  - Default (implementer): Newest first.
```

- Either agent may write a question. Only the developer answers a blocking question.
- An agent answers a non-blocking question only with a stated default.
- A mismatch between the plan and a test is always a question, never a silent fix.
- An edge case the tests miss is a non-blocking question, unless it leaves a criterion untested.
- A blocking question's answer sets its cause. The causes across tasks show how to write better
  tasks.

### Definition of Ready

- The goal is one clear sentence.
- Each acceptance criterion describes behaviour seen at the task's boundary (an API, a command, a
  screen, a file), so a test can be written before the code. Where no test can exist, evidence
  shows it.
- Each acceptance criterion has its criterion ID.
- Its autonomy is set.
- The tasks it depends on are named.
- No blocking question is open.
- It fits one pull request.

### Definition of Done

- Each acceptance criterion has a passing check, or evidence where no check can exist.
- The acceptance tests were committed before the code and have not changed since. The acceptance
  test check in CI enforces this.
- The implementer approved the acceptance tests before writing code, recorded in Evidence.
- All project checks pass.
- Stated defaults are listed in the pull request.
- Project documents are updated where the task changed what they say.
- Follow-up work is captured as Draft tasks.
- No secret appears in the code, the pull request, the logs or the evidence.
- The developer has checked what no check covers: the acceptance criteria prove the goal, the
  tests test the criteria, the stated defaults are acceptable, the documents are still true.
- The developer has merged the pull request.

### Misses

When a task comes back wrong, its file is fixed first: a clearer goal, sharper acceptance criteria,
a missing decision added to the documents. The task goes back to Ready and a fresh agent retries it,
which also proves the task file is now enough on its own. A task marked Agent that keeps missing
was labeled too high and becomes Guided. When the same kind of miss happens again, it becomes a
principle or a check.

When the implementer finds an acceptance test that looks wrong, at review or later while
implementing, it asks a blocking question and the task goes to Waiting. The developer looks into it
and sets the cause:

| Cause | Fix |
|---|---|
| Unclear task | The criterion is fixed, then a fresh test writer and a fresh implementer run |
| Wrong test | A fresh test writer fixes the test, then a fresh implementer runs |
| Wrong implementation | The test stays, and a fresh implementer runs |

A wrong test found only while implementing also shows the review missed it.

A problem found after a task is Done gets a new task. The archived task stays a record of what was
accepted; it gains a note pointing to the new task and, if its autonomy proved too high, the
corrected label.

## Further reading

- [docs/principles.md](docs/principles.md): the ground rules behind the workflow.
- [templates/](templates/): a template for every project file.

## Credits

Inspired by WS.Eng's write-up of its agent platform, by Șerban Petrescu at Trilogy:
[wseng.ai](https://wseng.ai/). What was taken, adapted, added and left out:
[docs/origins.md](docs/origins.md).
