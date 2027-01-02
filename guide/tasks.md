# Tasks

Each task is one file in `tasks/`, archived to `tasks/done/` once Done (see
[Files](project-files.md#files)). The number in its name is its identity, never its place in the
order. Template: [templates/task.md](../templates/task.md).

`tasks/order.md` holds the order: every numbered task not yet Done, one file name per line, in the
order the developer wants them built. In a project with [cycles](cycles.md), the current cycle's
section comes first, with its goal, then the tasks not in a cycle:

```text
## Cycle 3

- **Goal:** One patient can book a first appointment on staging.

012-clinic-calendar.md
013-open-slots.md

## Not in a cycle

014-book-appointment.md
015-booking-confirmation.md
```

Planning changes the order of the tasks not in a cycle; a cycle start or a task added during the
cycle changes the cycle's section. The next task is the first one in the cycle's section whose
dependencies are Done. Without cycles, the file is one plain list, and the next task is the first
Ready one in it whose dependencies are Done. The pull request that makes a task Done removes it from
the list.

A task file follows the [Writing](writing.md) rules for a document people read. It starts with its
title, then its fields as a list, such as `- **Status:** Ready`, then its goal. Links start with
`/`, so they resolve from the repository root and survive the move to `tasks/done/`. Criteria link
the decisions they cite, Depends on links the task files, and Feature links its part of the project
documents. One search over `tasks/done/` for `- **Feature:**` lists what has been built, by feature.

## Shaping tasks

These are guidelines for planning. The project adapts them, and none is checked.

- **End to end.** A task delivers one behavior through one boundary, end to end, such as an
  endpoint, a command or a screen. A horizontal task, such as "the repository layer", has no
  boundary a test writer can use.
- **Foundation tasks** are the exception, for setup that several tasks need, such as the project
  skeleton or a first migration. Each still names a boundary that can be checked, such as "the
  build runs". Most of its criteria are shown by evidence, and the task says which.
- **Setup names its places.** A setup task names what every later task builds on: module folders,
  packages, project or group IDs and paths. Left open, they stop the test writer.
- **Managed versions checked.** When the build framework manages library versions, planning
  compares them with the versions the technology decisions name. The decision records the version
  the build actually uses.
- **Contract tasks** fix an interface between two parts before either side is built, such as a
  change to an OpenAPI document. Both sides can then be built in parallel.
- **A walking skeleton first.** A new project starts with the thinnest end-to-end task that touches
  every part in the architecture overview.
- **Real dependencies only.** A task depends on another when its tests need the other's boundary.
  Being in the same area is no dependency. Fewer dependencies leave more tasks ready at once.
- **A dependency diagram.** The planning pull request may show the planned tasks as a small graph,
  so the developer reviews the plan's shape, not only a list.
- **A size one person can review in one sitting.** The default is about 400 changed lines of
  production code, plus its tests; the project sets its own limit in `AGENTS.md`. More than about
  five acceptance criteria, more than one boundary, or a goal that needs "and" suggest a split.
  Planning may keep a task that crosses boundaries as one when it still fits one review, and says
  why in the task's Notes. The retro asks whether each split was right.

## Risk

The risk level of a task says how it is tested and reviewed, so the effort goes where a mistake is
costly. Planning proposes it and the developer agrees.

| Risk | Covers | Tests | Review |
|---|---|---|---|
| High | Money, security, personal data, contracts, the data model, anything hard to undo | A test writer writes the acceptance tests before the code | A separate review, on another model than the implementer |
| Normal | Other behavior | The implementer writes them with the code | A separate review |
| Feel | Look, animation, sound, wording, prototypes | One that shows it starts | The developer tries it |

- A task takes the level of its riskiest part. When that part is small, splitting it off keeps the
  rest light.
- The level sets the default. The developer can change who tests and who reviews at
  [pickup](build.md#task-pickup). The navigator then writes the change in the task: `none` in the
  Test writer field, or the field emptied for a test writer.
- When the developer takes the implementer role of a task without a test writer, both role fields
  say `developer`, and the tests come with the code.
- An agent that finds the work riskier than its level stops and reports, and the reviewer checks
  that the level fits the change. The developer decides how the work continues.
- A task file without a Risk field counts as high.

Tests cost upkeep as well as time to write: a later feature may have to change them. At normal risk,
a test earns its place by covering a criterion or a mistake that would matter.

## Work in an issue

A single piece of work can live in a GitHub issue instead of a task file. Task files pay off when
several pieces are planned ahead or depend on each other. An issue suits one piece that can start on
its own, and every tool can read the queue.

- The issue holds the goal, the risk level, the acceptance criteria, the boundary and the expected
  stops. It gets the label `ready` once it meets the [Definition of Ready](#definition-of-ready) and
  the developer agrees.
- An agent claims it with a draft pull request that says `Closes #N`, opened from a branch with an
  empty commit. An open pull request that closes the issue means another agent holds it.
- The pull request takes the place of the task file: its description holds the plan, the questions,
  the evidence, who took each role and any misses. A draft is being worked on or waits for an
  answer, and its latest comment says which. Ready for review means the same as the status Review.
- When a test writer takes the issue, the description also names the last commit of the test writer and the test paths.
  The acceptance test check reads only task files, so the reviewer checks with `git diff --exit-code
  <commit> -- <paths>` that the final files match. Check each commit too, including changes later reverted.
  Only `Acceptance tests for issue N` commits may change those paths.
- Issues stand outside `tasks/order.md` and the cycles. The developer picks when one is built.

## Statuses

```mermaid
stateDiagram-v2
    [*] --> Draft: captured
    Draft --> Ready: agreed in planning
    Ready --> In_progress: claimed
    In_progress: In progress
    note right of In_progress
        Test writer, Implementer,
        or Developer
    end note
    In_progress --> Waiting: stop, or outgrew plan estimate
    Waiting --> In_progress: developer replied, or resized
    In_progress --> Tested: tests committed
    Tested --> In_progress: implementer starts
    In_progress --> Review: PR opened
    Review --> In_progress: miss
    Review --> Done: PR merged
    In_progress --> Done: evidence recorded (Developer task)
    Done --> [*]
```

- **Draft:** Captured, not yet clear.
  - Enters when: created in discovery or found during work.
  - Leaves when: it meets the Definition of Ready and the developer agrees, in planning, which gives
    it its number.
- **Ready:** Clear enough to start.
  - Enters when: agreed in planning.
  - Leaves when: its first role starts it, or the developer for a Developer task, once every task it
    depends on is Done and, in a project with cycles, it is in the current cycle.
- **In progress:** Being worked on. At high risk, tests come first, then code.
  - Enters when: a test writer starts it from Ready, an implementer starts it from Tested, or from
    Ready where it has no test writer, or a miss sends it back from Review.
  - Leaves when: the tests are committed (Tested), the pull request is opened (Review), or it needs
    the developer (Waiting).
- **Tested:** Acceptance tests committed, waiting for an implementer. A task without a test writer
  skips it.
  - Enters when: the test writer commits the tests with no blocking question open.
  - Leaves when: an implementer starts it.
- **Waiting:** Stopped on the developer.
  - Enters when: the task needs the developer (an answer, a pick or an action), or the change
    outgrows its plan estimate.
  - Leaves when: the developer replies or resizes; the task goes back to In progress.
- **Review:** Finished, waiting for acceptance.
  - Enters when: the pull request is opened.
  - Leaves when: the developer merges it (Done), or it misses (In progress).
- **Done:** Accepted.
  - Enters when: the pull request that set this status is merged, or a Developer task's evidence is
    recorded.
  - Leaves when: never; the file stays in the archive.

The pull request sets the status to Done and moves the task file to `tasks/done/`. The task
becomes Done and archived exactly when the developer merges it. Waiting and Review are the tasks
that wait on the developer. A Developer task skips Tested, and can end without a pull request; see
[Developer tasks](#developer-tasks).

## Developer tasks

A Developer task has no agents: its Test writer field is `none` and its Implementer field is
`developer`. The developer starts it and does the work, and the navigator helps where asked. It has
no acceptance tests: evidence shows each criterion. Once the navigator or the developer records that
evidence in the task file, the task is Done. If the task changed files, its pull request sets Done
and archives it, as for any task. Otherwise the next pull request moves its file to `tasks/done/`.
The Definition of Done items about acceptance tests, test approval and stated defaults don't apply.

## Definition of Ready

- The goal is one clear sentence.
- Each acceptance criterion describes behavior seen at the task's boundary (an API, a command, a
  screen, a file). The test writer can then write a test before the code exists. Where no test can
  exist, evidence shows it.
- Each acceptance criterion has its criterion ID.
- Its boundary is named: a signature, endpoint, command, screen or file, or a link to the document
  that defines it, such as a contract.
- The judgment calls and actions it expects, if any, are in its Questions section.
- The tasks it depends on are named.
- Its risk level is set. Where it has no test writer, its Test writer field is `none`.
- A Developer task's role fields are set.
- No blocking question is open.
- It fits one pull request a person can review in one sitting; see [Shaping tasks](#shaping-tasks).

## Definition of Done

- Each acceptance criterion has a passing check, or evidence where no check can exist.
- Where the task has a test writer, the acceptance tests were committed before the code. After that,
  only test writer commits, named `Acceptance tests for task NNN`, changed them. The acceptance test
  check enforces this naming for task files. For issues, follow Work in an issue above. The implementer approved the
  tests before writing code, recorded in Evidence.
- All project checks pass.
- Stated defaults are listed in the pull request.
- Project documents are updated where the task changed what they say.
- Follow-up work is captured as Draft tasks.
- No secret appears in the code, the pull request, the logs or the evidence.
- The developer has checked what no check covers: the acceptance criteria prove the goal, the
  tests test the criteria, the stated defaults are acceptable, the documents are still true.
- The developer has merged the pull request.

## Chores

Examples of a [chore](terms.md#chore) are a typo, a dependency bump, a refactor, or a bug fix
where the documents or existing checks already say what is right. A chore skips the task file and
the build roles:

1. The navigator writes a short brief: what changes, what already says it is right, what must stay
   as it is, and how to see that it is finished.
2. A separate agent makes the change from the brief, on its own branch, and opens a draft pull
   request with the brief after an empty claim commit, before changing files. It runs at low effort unless the navigator gives a
   reason for more. A chore that changes only documents needs no separate agent: the navigator makes
   it, as it maintains the documents. Tests, scripts, and build and CI files count as code.
3. A bug fix adds a regression test that fails before the fix.
4. All project checks pass.
5. The navigator proposes a [separate review](#separate-review), unless the change is trivial.
6. The pull request holds the brief, and says that the change is a chore, and why.

The navigator decides that a change is a chore. The developer can overrule that at PR review, and
the change then becomes a task. A brief that has to settle what is right describes a task, not a
chore. A change that touches a contract, the data model, or anything irreversible is never a chore,
and neither is one that changes how other [high-risk](#risk) code behaves, such as a bug fix in
payments. If a chore turns out to touch one, its agent stops and reports, and the navigator captures
it as a Draft task.

## Separate review

A fresh agent, the reviewer, reads a finished change before the developer's PR review. The navigator
proposes it for a task at [pickup](build.md#task-pickup), and for a chore when the change is
finished. The developer accepts it, gives it to another tool or skips it.

1. The reviewer follows its role text, [templates/roles/reviewer.md](../templates/roles/reviewer.md).
   It reports its findings in a comment on the pull request and edits nothing.
2. Whoever made the change checks each finding, fixes the confirmed ones, and answers the others
   with a reason.
3. The pull request says what the review found and what came of it. The navigator tells the
   developer about each finding that was not fixed, and why.

The reviewer runs at low effort by default, and on another model than the implementer where there is
one. The navigator proposes a higher effort level, with its reason, where a missed bug would be
costly, such as for money, security or concurrency. Fixing a finding is not a miss, and the task's
status stays as it is meanwhile.

A project that doesn't want the proposal says so in its `AGENTS.md`.
