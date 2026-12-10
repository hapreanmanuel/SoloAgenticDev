# SoloAgenticDev

A workflow for one developer building software with coding agents, packaged as a Claude Code
plugin with build roles any agent tool can take via `AGENTS.md`.
Provides a structure to follow and standardized artifacts to manage the lifecycle of each project.

## Status

Experimental. One developer has built and used the workflow on a few projects since November
2026. It isn't mature yet. Feedback is welcome as issues.

## Limitations

- **Changes without notice.** A project that uses the workflow may get unannounced updates, even
  drastic changes to the process. The workflow can still change direction, as it already has
  several times. It has no versions, changelog or migration notes, and an update takes the latest
  commit.
- **Optimized for one developer.** The workflow is shaped around one developer's way of working,
  not only tested by one. Teams are out of scope, though many of its concepts apply to them.
- **Claude Code first.** It started as a Claude Code plugin and was later broadened so that any
  coding agent can take a task's build roles, a major change to the workflow. Shaping, planning
  and review still run in Claude Code.
- **Not tested across a whole lifecycle.** No project has run through every stage yet. Parts of
  the workflow, such as cycles and retros, haven't run through real use.
- **Little support for bugs.** Reporting, triaging and working on bugs has weak to almost no
  support. A bug fix runs as a [chore](#chores).
- **Broad scope.** It is ambitious: it tries to solve many problems at once and to replace tools
  such as a task board, which may be more than a solo developer needs.
- **Weak onboarding of existing projects.** Most of its structure comes from work on new projects,
  and it gives little guidance for adopting a project that already has code and documents.

## Install

Try the workflow on a new side project first. Using it in a project adds files there, such as task
files, decision records and CI checks.

In Claude Code, add the marketplace and install the plugin:

```text
/plugin marketplace add hapreanmanuel/SoloAgenticDev
/plugin install soloagenticdev@soloagenticdev
```

From a shell, the same is `claude plugin marketplace add hapreanmanuel/SoloAgenticDev`, then
`claude plugin install soloagenticdev@soloagenticdev`. To update, run
`claude plugin update soloagenticdev@soloagenticdev`, or choose Update now in `/plugin`. The plugin
has no version number, so an update takes the latest commit. See Claude Code's
[plugin docs](https://code.claude.com/docs/en/plugins/install.md).

Other agent tools take the build roles without the plugin. Copy
[templates/agents.md](templates/agents.md) to the project's `AGENTS.md` and
[templates/roles/](templates/roles/) to its `docs/roles/`, then start the tool on a task file with
its role text.

## Purpose

A solo developer working with coding agents plays every role at once: product owner, analyst,
architect and QA. Without structure, what was agreed lives in the developer's head and in whatever
one session remembers. New sessions spend their start rebuilding the same understanding, and long
sessions grow costly. When a task is vague, an agent working alone is more likely to fail. Worse,
it may produce something that looks right and hides a flaw.

SoloAgenticDev makes working with coding agents more productive. It borrows from Scrum and adapts it
to agentic development. An agent takes a task alone, judged by checks, and stops only where the task
needs something the developer alone can give: an answer, a pick or an action. Each task names the
stops it expects.

## Out of scope

- Teams. The workflow assumes one developer who holds every role.
- Project management. It has no time boxes, points, velocity or reports.
- Throwaways and prototypes. The workflow is for products with an ecosystem around the code, and
  a developer applies it to them by choice.
- A fixed structure above the project. A product proposes a hub, even with one project, and adapts
  its layout.
- A replacement for CI. It adds checks to a project's CI, it doesn't provide one.

## Pillars

**Alignment: a common understanding of objectives and scope.** The navigator questions the
developer until the objectives, what is out of scope, and the decisions with their trade-offs are
settled. It writes the result into the project's documents. The agreement lives in the project, not
in a session, so the developer and every agent start from the same understanding. Produces: the
README's Objectives and Out of scope, `docs/decisions.md`, and the documents the project needs. In
a hub, Framing applies the same pillar to the whole product and produces handoffs.

**Breakdown: work split into small, uniformly described tasks.** Each task has a goal, acceptance
criteria and the stops it expects. It is clear enough that an agent can do it from the task file and
the documents alone. Tasks that don't depend on each other can run in parallel. Produces: task
files.

**Verification: done is proven, not claimed.** Acceptance criteria become tests written before the
code, and project rules become build and CI checks. Complex tasks can still drift from the
standards over many iterations. The plan estimate flags a change that outgrows its plan. After a
miss, the task is fixed first and the work continues from it. The developer's PR review covers what
no check can. Produces: tests, checks, evidence, a pull request.

## Loop

Work in a project runs through Discovery and Planning, then through cycles. Each cycle builds a
group of Ready tasks and ends in a retro, then the next cycle starts. Discovery and Planning run
again when new work arrives or too few Ready tasks are left. In a hub, Framing comes first and
hands each project its work.

```mermaid
flowchart BT
    subgraph hub["Hub: one per product"]
        framing["<b>Framing</b><br/>alignment, product level"]
    end

    subgraph project["Project: one per codebase"]
        direction LR
        discovery["<b>Discovery</b><br/>alignment"]
        planning["<b>Planning</b><br/>breakdown"]
        docs[("Project<br/>documents")]

        subgraph cycle["Cycle: repeats"]
            direction LR
            start["<b>Cycle start</b><br/>tasks and a goal"]
            build["<b>Build</b><br/>verification"]
            retro["<b>Retro</b><br/>looking back"]
            start --> build --> retro
        end

        discovery --> planning --> start
        retro -- "next cycle" --> start
        build -- "miss: fix the task" --> planning
        build -- "blocking question" --> discovery
        build -- "Done" --> docs
        docs -- "new work" --> discovery
    end

    hub == "handoff issue" ==> project
    project -. "question, on the<br/>project's tracker" .-> hub
    project -. "product question,<br/>through the developer" .-> hub
```

- **Framing**
  - Pillar: Alignment, for the product.
  - Who: the developer and the Hub Navigator together, in the hub.
  - Resolves: which projects the product needs, what each covers, which project owns new work.
  - Ends when: each project the work touches has its handoff.
- **Discovery**
  - Pillar: Alignment.
  - Who: the developer and the Project Navigator together.
  - Resolves: objectives, what is out of scope, priorities, blocking questions.
  - Ends when: the decisions are written and no blocking question is open.
- **Planning**
  - Pillar: Breakdown.
  - Who: the developer and the Project Navigator together.
  - Resolves: Definition of Ready, expected stops, order, which tasks run in parallel.
  - Ends when: the agreed tasks are Ready.
- **Cycle start**
  - Pillar: Breakdown.
  - Who: the developer and the Project Navigator together.
  - Resolves: the cycle's tasks and its goal.
  - Ends when: the developer merges the pull request that adds the cycle to `tasks/order.md`.
- **Build**
  - Pillar: Verification.
  - Who: per task, a test writer agent then an implementer agent; the developer does the PR review
    and merges.
  - Resolves: Definition of Done.
  - Ends when: every task in the cycle is Done, or carried over to the next cycle.
- **Retro**
  - Pillar: Verification, for the way of working.
  - Who: the developer and the Project Navigator together.
  - Resolves: what the cycle showed, and what changes because of it.
  - Ends when: the developer merges the cycle-closing pull request.

See [Cycles](#cycles) for how a cycle starts, ends and is looked back on.

In discovery the navigator opens with questions: what the work is for, who it serves, what is out
of scope, which options exist and what each costs. The navigator names weak spots and unclear points
instead of filling them in. Discovery runs in this order:

1. An overview of the domain: its parts and their trade-offs, before any decision is asked for.
2. Users and what they do.
3. Behavior: what the project does for them.
4. Interfaces to other systems.
5. Data.
6. Technology.

Discovery takes one topic at a time, with at most two questions per turn. A topic raised early is
parked as an Open decision until its turn. After each topic, the navigator plays a skeptical
reviewer from the domain and the developer defends the decisions in their own words.

A round of discovery covers a few related topics and starts by drafting their questions. Each
question is an Open entry in `docs/decisions.md` whose title is the question. The list shows the
size of the round before any question is answered. The round's pull request answers them, and an
answered entry's title is rewritten as the statement of the decision. A question still open at
merge stays Open and names what it waits on.

Discovery need not settle everything up front. For each topic, the navigator asks whether the
first build would go wrong if it stays undecided. A decision best taken when the work reaches it
stays Open, and names where it is expected to be taken, such as "when the first build reaches
payouts". A value that needs data nobody has measured yet is Inferred, and names the measurement
that confirms or replaces it.

Where the project keeps an architecture overview (see [Project documents](#project-documents)),
the pull request of each round of discovery updates it. The developer reviews the overview and
the decisions it cites, as a solution architect would. This adds to the reviewer pass after each
topic.

Each decision runs through the [decision flow](#decision-flow).

The navigator checks each objective, each out-of-scope item and each decision for more than one
reading, and asks which one is meant. A common split is "not in the product" against "not the
developer's effort". The wording then says only the reading the developer chose.

Before writing a decision, the navigator lists the agreed points in chat as one-line bullets, in
the developer's words where they gave them, and gets a yes. After writing, and again after any edit
for style, the navigator checks the entry against that list point by point. Each defined term in a
rule, such as a state or a glossary term, is checked against its definition. The list goes in the
pull request description. Drift enters when a discussion becomes an entry, and when an entry is
shortened.

Each decision is one entry in `docs/decisions.md`, written from
[templates/decision.md](templates/decision.md):

- One decision per entry. The title answers one question and holds no "and", and it covers every
  rule in the outcome. The navigator splits a combined decision before writing it.
- Every rule in the outcome follows from the chosen option. A rule that could have gone another way
  answers a question of its own, so it gets its own entry.
- The options are weighed against the decision drivers in one table. A small choice with no real
  alternative weighed, such as a value or a standard practice, may keep only its title, date,
  status and summary.
- The consequences name the cost of the choice, and what reversing it later would cost.
- A decision says what and why, never when. Which release builds something belongs in the hub's
  go-live plan, or without a hub in the document that plans releases, such as the requirements.
- An entry states the current agreement. When a decision changes, the navigator edits its entry. A
  former choice stays in Considered Options, with the reason it lost.

`docs/decisions.md` is the one place to read what the project decided and why. When work
contradicts a decision, the navigator quotes both side by side and proposes which one changes. The
developer chooses, and the same change fixes the other side. A contradiction never waits for later.

A decision can come up in any step, not only in discovery. Planning may find a choice discovery
never reached, such as a build tool or a test stack. It is recorded in the pull request of the work
that found it, with the same entry rules and the agreed points confirmed first. Discovery stays the
step for topics that need exploring.

The decisions check in CI enforces the rules a script can check; see [Files](#files).

Besides discovery, planning and cycles in order, the loop has five paths:

- A **stop** during build goes to the developer: an answer, a pick or an action. An answer or a pick
  often becomes a new decision. See [Stops](#stops).
- A **miss** at PR review sends the task back with a clearer task file, and the work continues on
  the same pull request.
- A task that is **Done** updates the project documents and moves to the archive. Later discovery
  and planning start from those documents.
- A **question** to the hub is one the project's handoffs leave open and the project can't settle
  alone. The project asks it on its own issue tracker, and the hub answers there. See
  [Between hub and projects](#between-hub-and-projects).
- A **product question** challenges the project's scope or its existence, such as whether an
  existing product could replace it. It is hub work, and it reaches the hub through the developer.
  See [Between hub and projects](#between-hub-and-projects).

The project documents hold what is true; archived tasks hold what was done.

## Cycles

A cycle is a group of Ready tasks that should go in together, built toward one goal and ended by a
retro. The retro brings hindsight while the work is fresh, and lessons reach the next cycle instead
of piling up. Planning can therefore think far ahead: it writes the tasks, and each cycle takes the
ones that go in next. A cycle can take every Ready task.

### Cycle start

The developer and the Project Navigator pick the cycle's tasks and its goal. The goal is one
sentence saying what is true once the cycle's tasks are Done. It is free text: cycles and releases
are independent, and the go-live plan alone says what a release holds.

The pick is a `## Cycle N` section at the top of `tasks/order.md`, with N counted from 1 in each
project. See [Tasks](#tasks). One cycle runs at a time. Agents start a build role only on a task in
the current cycle. A task that arrives during a cycle joins it or waits for a later cycle; the
developer chooses. A task that joins gets a line under Notes, `Added during cycle N`.

### Cycle end

A cycle ends when its tasks are Done. Carrying an unfinished task over to the next cycle is the
exception: the developer chooses it, and the task file gets a line under Notes,
`Carried over from cycle N`. A task carried over a second time goes back to Planning, to be split or
rethought.

### Retro

Every cycle ends in a retro. The Project Navigator runs it with the developer in one session, and
they fill in the numbers together. It reads the task files of the cycle's tasks and the cycle's
pull requests. The Notes lines `Added during cycle N` and `Carried over from cycle N` give the
tasks added mid-cycle and the tasks carried over.

The retro is the description of the cycle-closing pull request, written from
[templates/retro.md](templates/retro.md) and labeled `retro`. It keeps the template's headings:
Goal, Dates, Tasks, Numbers, What worked, What didn't, Lessons and Actions. Its Numbers table keeps
these rows, named as written, so every project's retros can be compared:

- Tasks done
- Tasks carried over
- Tasks added mid-cycle
- Misses (by cause)
- Blocking questions (test writer / implementer)
- Question causes
- Judgment calls and actions (expected / unforeseen)

A project may add rows, never rename or remove these.

Every action names its home. An action for the project is a change in the same pull request, such
as a rule in `AGENTS.md`, a check, a fixed decision or a task. The pull request also removes the
`## Cycle N` section from `tasks/order.md`. A carried-over task moves to the top of the tasks not in
a cycle, and the next cycle includes it. An action for the hub or for the workflow leaves as a note
through the developer. No retro file stays in the project and the hub keeps no copy: the merged
pull request is the record.

The cycle-closing pull request only closes the cycle. The next cycle starts on its own.

## Decision flow

Whenever the developer decides, in discovery, in planning or at a stop, the navigator runs the same
flow:

1. The context and framing: what the decision is about and why it comes up now.
2. The question, then the options and their drawbacks. Where it helps, the options are something
   to see or try: variants, sample output, a small tool.
3. The navigator's own preference, last, not as a single recommended option ready to accept.
4. When the developer's pick differs from the navigator's view, the navigator says so and they talk
   it through.

A preference seen first biases the pick; arguing the options out shows what each one costs.

## Hub

The hub is the developer's home for a product. It holds everything outside the scope of the
product's projects. A product with one project still has material that lives outside its code,
such as market research, pricing or a release date. Its contents fall into these buckets:

- **Ambitions:** why the developer builds the product, such as income, learning or a portfolio.
- **Product:** who it serves, its market, how it differs, its pricing.
- **Product scope:** what the product as a whole does, its goals and its non-goals.
- **Product map:** which projects the product needs, what each one owns, and how they fit together.
- **Running the business:** cost limits, legal, content, the go-live plan and the business risks.

What no project owns lands in the hub by exclusion, such as a local setup that runs several
projects together. A technical risk belongs to the project it concerns, though the hub may test it
with a spike.

Any work can start in the hub. The hub stays shallow: it decides what is needed and which project
owns it, and hands the rest to the projects. A hub limit reaches a project as a requirement, never
as a reason: "runs for under €20 a month", not the budget behind it. The go-live plan says what
each release must offer, and its handoffs pass that on to the projects.

### Framing

Framing is the hub's only step: the Alignment pillar applied to the whole product. It decides
which projects the product needs, what each one covers, and which project owns new work. A project
is one codebase that would be run by a separate team or organization in the industry, and that
makes sense on its own. Framing for a new product ends when each project has its first handoff.
Framing for new work ends when each project the work touches has its handoff.

Framing questions the developer the way discovery does: one topic at a time, each objective
and out-of-scope item checked for more than one reading, one decision per entry in the hub's
`docs/decisions.md`. Before a project's first handoff, Framing asks whether an existing product or
service could cover that project instead: build or buy.

### Handoffs

A handoff passes work from the hub to a project. It is an issue on the project's repository,
labeled `handoff`, with its body written from [templates/handoff.md](templates/handoff.md). The
developer creates the project's repository, and the first handoff is its first issue. A later
handoff carries a feature or rule agreed in the hub.

Nobody edits a handoff's body after it is opened. Questions about it are comments on the issue,
and the hub answers there. An answer that changes what the hub asks for is a new handoff.

The project's discovery absorbs a handoff into the project's own documents, in its own words, and
settles what it leaves open. The document that absorbs it links to the issue, and the pull request
that updates the documents closes it. The issues stay as the record of what the hub asked for.

### Rules

1. **What, not why.** A handoff passes on a requirement, never the hub's reason for it. The
   project's decisions then rest on its own requirements, not on concerns it can't see.
2. **Stands alone.** A project names no hub concern and no sibling project, only roles such as
   "a game studio".
3. **Who and what, never how.** The hub decides which project owns a need and what it must do. The
   project's discovery decides how. When a topic is agreed for one project, or needs detail inside
   one project, the navigator says so and proposes a handoff.
4. **Spikes are throwaway.** The hub can write a spike. It stays in the hub until it has given its
   value. The navigator then records the lesson and proposes deleting it.

### Between hub and projects

The project's issue tracker is the only place where hub and project meet:

| Side | Reads | Writes |
|---|---|---|
| Project | Its own folder and its own issues | Its own folder; questions on its own issues |
| Hub | Its own folder; its projects' `handoff` and `question` issues | Its own folder; handoffs and answers on its projects' issues |

Neither side reads or commits to the other's files. Each folder's git-ignored
`.claude/settings.local.json` denies `Read` and `Edit` on the others' folders, by absolute path.
These rules guard against mistakes; they don't enforce the separation. They block the file tools
and the file commands Claude Code recognizes in Bash, such as `cat`. A script or a recursive search
can still read the other folders.

When a project needs something its handoffs don't settle, it assumes what a team in the industry
would. It records the assumption as a decision with the status Inferred. Where no fair assumption
exists, it records an Open decision and asks the hub. The question is a comment on the handoff it
concerns, or else a new issue labeled `question`. The navigator writes the question so it stands
alone. The Open decision names the issue, and becomes Agreed once the hub's answer is absorbed.

A product question doesn't fit a `question` issue: the project would ask whether it should exist,
and it can't name the alternative. The navigator stops that topic, says it is hub work, and gives
the developer a note that stands alone. The developer takes it to a hub session. The project keeps
working on its handoffs until the hub decides; a new handoff carries the decision.

Project work can also turn up material that belongs in one of the hub's buckets, such as a pricing
idea or a cost concern. The navigator names it and gives the developer a note for the hub, the same
way.

## Terms

- **Navigator:** The role that works with the developer. It is a role, not a session; it runs in
  the main session. The developer decides the direction; the navigator asks, proposes and records.
- **Hub Navigator:** One per hub. Runs framing, proposes handoffs, answers the projects' `question`
  issues, and never reads a project's files.
- **Project Navigator:** One per project repository, so a product can have several. Runs
  discovery, planning and chores, and asks the hub through `question` issues or a note for the
  developer. It starts the build roles and reads what they report on the pull request (stops and
  the pull request itself); it takes no build role itself.
- **Product:** What the developer builds and offers, made of one or more projects.
- **Hub:** The developer's home for a product: everything outside its projects' scope. See
  [Hub](#hub).
- **Framing:** The hub's step: which projects the product needs and which one owns new work. See
  [Framing](#framing).
- **Ambition:** Why the developer builds the product. It lives in the hub.
- **Goal:** A result the product should reach, measurable where it can be. It lives in the hub.
- **Non-goal:** Something the product deliberately doesn't do or pursue. It lives in the hub.
- **Project:** One codebase that makes sense on its own and runs through the loop.
- **Objective:** What one project achieves for its users, in its own terms, with no hub reason.
- **Handoff:** An issue the hub opens on a project's repository to pass it work. See
  [Handoffs](#handoffs).
- **Feature:** A capability the project gains, described in the project documents and split into
  tasks.
- **Task:** One piece of a feature that can be built and checked on its own, recorded in one task
  file. A code task ends in one pull request.
- **Chore:** A change that adds no behavior at a boundary, made without a task file. See
  [Chores](#chores).
- **Cycle:** A group of Ready tasks built together toward one goal, ended by a retro. See
  [Cycles](#cycles).
- **Boundary:** Where a task's behavior is seen from outside: a signature, an endpoint, a command, a
  screen or a file. The task names it before any test is written.
- **Acceptance criteria:** Checkable statements that prove a task works. Each has a fixed ID within
  its task, `C1`, `C2` and so on, which tests and questions name.
- **Plan estimate:** The number of lines the plan expects to change. If the change grows past twice
  the estimate, work stops and the task goes to Waiting, so the developer can split it or accept the
  new size.
- **Stop:** A point where a task needs something only the developer can give: an answer, a pick or
  an action. The task waits until it gets it. See [Stops](#stops).
- **Blocking question:** An open point where a wrong guess would be costly or hard to undo, such as
  something irreversible, a contract, the data model, scope, spending, security or privacy. A choice
  PR review can still change cheaply, such as a name in the documents' terms, isn't costly: it gets
  a stated default. A blocking question stops the task until the developer answers.
- **Judgment call:** An open point that rests on the developer's judgment rather than a check, such
  as look and feel, tuning or a choice between valid options, and that can't be decided until part
  of the task is built. One that can be decided earlier is settled in planning and becomes a
  criterion. One that is foreseen but needs something built first is an expected stop.
- **Stated default:** An agent's choice on an open point that needs no stop, written in the task
  with its reason. A judgment call the task doesn't name gets one, in a `[judgment]` entry. The
  developer can overrule it at PR review.
- **Test approval:** The implementer's check of the acceptance tests against its plan and the
  criteria, before it writes code. See [Build roles](#build-roles).
- **PR review:** The developer's check of a pull request before merging it: what no check covers.
  See [Definition of Done](#definition-of-done).
- **Decision status:** One of five.
  - **Open:** Not settled yet; its title is the question, and it names what it waits on or where
    it is expected to be taken.
  - **Inferred:** Assumed where nothing settles it yet, as a team in the industry would or as a
    first value until data exists; it names what would confirm or replace it.
  - **Agreed:** Settled with the developer.
  - **Replaced:** Folded into the decision it points to.
  - **Dropped:** No longer applies.
- **Check:** A test, build step or CI job that passes or fails without anyone's judgment.
- **Evidence:** Output that shows an acceptance criterion holds where no check can: a log, a
  screenshot, a command's output. It names the command or steps that produced it and the revision
  they ran on.
- **Acceptance test:** A test the test writer derives from an acceptance criterion before any code
  exists. The implementer approves it before writing code, makes it pass and never changes it. Only
  a test writer commit changes it.
- **Spike:** Throwaway code that proves an idea or answers a question. It is deleted once its lesson
  is recorded. In a project, a spike is a task; in a hub, it stays in the hub.

## Project documents

Every project has:

- `README.md`: What the project is, its objectives and what is out of scope in the first lines, and
  links to the other documents. Reader: developer, first.
- `AGENTS.md`: How to build, test and run, the conventions, how to take a build role, and links to
  the other documents. Reader: agents of every tool, first.
- `CLAUDE.md`: An import of `AGENTS.md`, then only what is specific to Claude. Reader: Claude.
- `docs/decisions.md`: An index of the decisions grouped by area, one summary line each, then one
  entry per decision from [templates/decision.md](templates/decision.md): status, context, decision
  drivers, options weighed against them, the chosen option and why, its consequences and the cost of
  reversing it, and its sources. Reader: both.

A hub has the same documents. Its README starts with the product idea in one line, and proposes
the sections Ambitions, Goals, Non-goals, Projects with their repositories, and Documents, from
[templates/hub-readme.md](templates/hub-readme.md). The hub adapts them to the product. Its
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

[templates/](templates/) holds only the files the loop needs to run. They change through use: a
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
.github/workflows/
  acceptance-tests.yml    the acceptance test check
  decisions-check.yml     the decisions check
tasks/
  order.md                the current cycle and the build order of open tasks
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
- Decisions in `docs/decisions.md` are grouped by area. An area is a code of two to four capital
  letters and a name, such as `ARCH` for architecture. Each project picks its own areas;
  [templates/decision.md](templates/decision.md) suggests a starting set.
- A decision's ID is its area code and a three-digit number counted within that area: `ARCH-001`,
  `UX-001`. A new decision takes the next number after the highest in its area.
- A decision that moves to another area takes the next number there. The same change updates every
  citation of its old ID, in the documents, the tasks and the code.
- A decision cites another by its ID, and only a current one.
- Each decision entry has an anchor with its ID in lowercase, as GitHub writes anchors, on the line
  above its heading: `<a id="arch-001"></a>`. Links to a decision use it, such as
  `/docs/decisions.md#arch-001`, so they survive a change of title. The index links each ID to its
  entry.
- A decision folded into another becomes a stub: its title, Date, `Replaced by` the other's ID, and
  a Summary saying what moved. A decision that no longer applies becomes a stub with the status
  Dropped and a Summary saying why.
- The decisions check, from [templates/decisions-check.yml](templates/decisions-check.yml), fails a
  pull request that breaks these ID rules or the decision rules in [Loop](#loop).
- Templates are named after the document type they produce, in lowercase: `templates/readme.md`
  produces `README.md`, `templates/hub-readme.md` a hub's `README.md`, `templates/task.md` a task
  file.
- An acceptance test's name starts with the task number and the criterion ID, in the language's
  own naming style: `012-C1 rejects an empty name`, `test_012_c1_rejects_empty_name`.
- The framework's own parts (skills, agents) are named after their role, in lowercase kebab-case:
  `workflow`, `test-writer`, `implementer`.

## Writing

Task files and project documents follow seven rules, so the developer and every agent read them the
same way:

- **One term, one meaning.** The same word names the same thing every time, with no synonyms.
  A project with its own terms defines them in one document.
- **One item per line.** Each instruction, acceptance criterion or plan step gets its own line.
  Steps in order are a numbered list.
- **Active voice.** Each sentence names who does what.
- **Short sentences.** At most 20 words for an instruction, 25 for a description.
- **Certainty as stated.** A hedge stays a hedge: "may have failed" never becomes "failed". This
  matters most in evidence, stated defaults and pull requests.
- **Headings say what their section holds.** A reader picks a section from the list of headings
  alone.
- **Readable where it renders.** GitHub wraps the text in tables, but not in code blocks, and it
  shows front matter as one wide table. A document people read has no front matter: its fields are
  a list under its title. A table holds short values in a few columns; where several columns need
  full sentences, a list reads better. Lines in code blocks stay under about 100 characters.

Agents read a document longer than about 300 lines in parts. They read its headings first, or its
index where it has one, then only the sections the work needs. They find a section by searching
for its heading and read up to the next heading of the same level. They read the whole document
only when the work concerns most of it, such as a review of that document.

## Tasks

Each task is one file in `tasks/`, archived to `tasks/done/` once Done (see [Files](#files)). The
number in its name is its identity, never its place in the order. Template:
[templates/task.md](templates/task.md).

`tasks/order.md` holds the order: every numbered task not yet Done, one file name per line, in the
order the developer wants them built. The current cycle's section comes first, with its goal, then
the tasks not in a cycle:

```text
## Cycle 3

- **Goal:** One player can launch and spin the first game on staging.

012-launch.md
013-game-state.md

## Not in a cycle

014-spin.md
015-game-client.md
```

Planning changes the order of the tasks not in a cycle; a cycle start or a task added during the
cycle changes the cycle's section. The next task is the first one in the cycle's section whose
dependencies are Done. The pull request that makes a task Done removes it from the list.

A task file reads as a page on GitHub. It starts with its title, then its fields as a list, such
as `- **Status:** Ready`, then its goal. It has no front matter, which GitHub shows as one wide
table. Links start with `/`, so they resolve from the repository root and survive the move to
`tasks/done/`. Criteria link the decisions they cite, Depends on links the task files, and Feature
links its part of the project documents. One search over `tasks/done/` for `- **Feature:**` lists
what has been built, by feature.

### Shaping tasks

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

### Statuses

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
  - Leaves when: a test writer starts it, or the developer for a Developer task, once every task it
    depends on is Done and it is in the current cycle.
- **In progress:** Being worked on: tests first, then code.
  - Enters when: a test writer starts it from Ready, an implementer starts it from Tested, or a miss
    sends it back from Review.
  - Leaves when: the tests are committed (Tested), the pull request is opened (Review), or it needs
    the developer (Waiting).
- **Tested:** Acceptance tests committed, waiting for an implementer.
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

### Build roles

In build, two roles work on each task, one after the other, on the task's feature branch. Whoever
writes the code never writes the tests that judge it.

- **Test writer**
  - Gets: the task file and the documents it links to.
  - Produces: failing acceptance tests that cover each criterion and its edge cases, in one commit,
    listed in the task file; questions on what the criteria don't settle.
- **Implementer**
  - Gets: the task file, the project documents and the failing tests.
  - Produces: a plan, the approval of the tests, code that passes them, its own unit tests, and the
    pull request.

The implementer writes its plan, then checks the acceptance tests against the plan and the
criteria: that is test approval. It stops on a blocking question. Otherwise it records the approval
in Evidence and implements, with the acceptance tests untouched, and stops at each judgment call
and action the task names when the work reaches it.

Any agent tool can take either role, and so can the developer. The two roles can go to one tool or
to two: one tool writes the tests and another writes the code, or one tool takes the whole task in
two separate sessions. The developer takes at most one of the two.
The task file records who took each role, in its Test writer and Implementer fields, by the agent
tool's own name, such as `claude` or `codex`, or `developer`. Each tool has one name, the same in
every session, and `AGENTS.md` lists the names the project uses. Planning may fill them in ahead;
whoever starts a role writes or keeps their name. Claude's test writer runs on a cheaper model by
default. A name may carry a model, such as `claude/opus`, for tests that need more reasoning, such
as complex state or concurrency.
With the misses count, the names show which pairings come back wrong.

Each role's steps live in its role text, [templates/roles/](templates/roles/), copied into the
project's `docs/roles/`. Every tool reads the same text, and a project may adapt its copy. Each run
of the test writer ends with its commit. A later fix to the tests is another test writer commit,
never an implementer change. The main session only hands work to the roles, so it stays small.

A task is claimed before any work on it. The role that starts a Ready task pushes the task's branch
at once and opens a draft pull request titled with the task number and title. An open pull request
with that number means another agent holds the task; a rejected push means the same, when two
claim at once. Each role then claims its turn with a comment on the pull request naming the role.
A newer comment taking the same role means another session holds it. The task keeps this one
branch and pull request until it is Done: the implementer continues on it and marks it ready for
review. A claim is not an assignment: Planning may fill in the role fields ahead, and the claim
shows who started.

One writer per branch: only the role that holds a task writes the task's branch. The developer and
the navigator may create branches and pull requests of their own, but never write a branch another
agent holds. They act on a task through comments on its pull request: the developer's reply at a
stop, a miss and its cause, and a fix to the task file after a miss. The role that takes the task
next records each one word for word in the task file, and sets the status. A second writer on a
branch risks a rejected push or a silently stale copy, and blurs who wrote what.

The role texts also carry guidelines for readable tests and code. The tests matter most: a reader
opens them first to understand the code. The project's conventions in `AGENTS.md` come before
the guidelines.

### Developer tasks

A Developer task has no agents: its Test writer field is `none` and its Implementer field is
`developer`. The developer starts it and does the work, and the navigator helps where asked. It has
no acceptance tests: evidence shows each criterion. Once the navigator or the developer records that
evidence in the task file, the task is Done. If the task changed files, its pull request sets Done
and archives it, as for any task. Otherwise the next pull request moves its file to `tasks/done/`.
The Definition of Done items about acceptance tests, test approval and stated defaults don't apply.

### Stops

A task pauses when it needs something only the developer can give, and resumes once it has it:

- **An answer**, when a wrong guess would be costly or hard to undo: a blocking question.
- **A pick**, when the result rests on the developer's judgment rather than a check: a judgment
  call.
- **An action**, when a step needs the developer's own identity, authority or presence: something
  an agent can't or mustn't do in their place.

Planning writes the judgment calls and actions it expects in the task's Questions section. Blocking
questions are settled before the task is Ready. An agent stops at every blocking question and
action, expected or not, and at each judgment call the task names. The implementer writes any other
judgment call it meets as a `[judgment]` entry with a stated default, so the developer sees it at PR
review and the retro counts it.

Every stop runs the same way. The role writes what it needs in the task file, with what makes the
reply possible: for a pick, the options and something to see or try, such as variants, sample output
or a small tool on the branch. It sets the Status to Waiting, commits, pushes and reports. The
developer replies in a comment on the pull request, with a navigator session where it helps; the
navigator takes the developer through a question or a pick with the [decision flow](#decision-flow).
The role records the reply word for word and continues.

An entry planning wrote is expected; an entry a role wrote is unforeseen. The retro counts judgment
calls and actions both ways, and blocking questions in their own row. Unforeseen entries show where
planning can see further next time.

### Questions

Questions live in the task file's Questions section, each naming its criterion, where it has one,
and who wrote it:

```text
- [blocking] C2 (test-writer): Is a blank name the same as a missing one?
  - Context: the signup form trims the name, then checks that it is present.
  - Conflict: C2 refuses a missing name, and says nothing of a name of only spaces.
  - Stakes: one validation rule and its error message.
  - Options: the same as missing, refused with the same error; or a separate error.
  - Proposal: the same as missing.
  - Answer (developer): The same as missing.
  - Cause: unclear task
- C3 (implementer): The sort order isn't stated.
  - Default (implementer): Newest first.
- [judgment] C4 (planning): Which color theme ships?
  - Context: the theme sets the look of every screen that follows.
  - Options: light, dark or high contrast, each applied to the signup screen on the branch.
  - Proposal: dark, the closest to the brand colors.
  - Pick (developer): The dark theme.
- [action] (planning): Create the email provider's sandbox account.
  - Done (developer): Created; its key is set in the CI secrets as `MAIL_API_KEY`.
```

- Either role may write a question, and planning writes the judgment calls and actions it expects.
  Only the developer answers a blocking question, makes a pick or takes an action, and replies in a
  comment on the task's pull request. The role that stopped records the reply, and for a blocking
  question its cause, under the entry, word for word, then continues.
- A blocking question stands on its own, so the developer can answer it without opening the code.
  Its context works through the inputs and the rule in plain words, with no names only the code
  defines. Its stakes say how much rides on the answer, from a test example to a published name or
  an amount.
- An agent answers a non-blocking question only with a stated default.
- A mismatch between the plan and a test is always a question, never a silent fix.
- An edge case the tests miss is a non-blocking question, unless it leaves a criterion untested.
- A blocking question's answer sets its cause. The causes across tasks show how to write better
  tasks.

| Cause | Fix |
|---|---|
| Unclear task | The criterion is fixed, the test writer updates the tests, and the implementer continues |
| Missing decision | The decision is added to the documents, and the implementer continues |
| External dependency | The developer settles what the task waits on outside the project, and the implementer continues |
| Wrong test | The test writer fixes the test, and the implementer continues |
| Wrong implementation | The test stays, and the implementer continues |

A decision that changes a criterion makes the cause an unclear task. So does a decision that
exists but leaves a term, a name or an order undefined. A decision the build has overtaken, such as
a library version the build framework sets, is a missing decision: its entry is updated.

Every fix keeps the task on its branch and pull request. The implementer continues from the current
code and the fixed task file; it doesn't start over.

### Definition of Ready

- The goal is one clear sentence.
- Each acceptance criterion describes behavior seen at the task's boundary (an API, a command, a
  screen, a file). The test writer can then write a test before the code exists. Where no test can
  exist, evidence shows it.
- Each acceptance criterion has its criterion ID.
- Its boundary is named: a signature, endpoint, command, screen or file, or a link to the document
  that defines it, such as a contract.
- The judgment calls and actions it expects, if any, are in its Questions section.
- The tasks it depends on are named.
- A Developer task's role fields are set.
- No blocking question is open.
- It fits one pull request a person can review in one sitting; see [Shaping tasks](#shaping-tasks).

### Definition of Done

- Each acceptance criterion has a passing check, or evidence where no check can exist.
- The acceptance tests were committed before the code. After that, only test writer commits,
  named `Acceptance tests for task NNN`, changed them. The acceptance test check in CI enforces
  this naming.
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

A miss is a task the developer sends back at PR review. The developer names its cause in a
comment on the pull request, as for a blocking question. The source is fixed first: a clearer goal,
sharper acceptance criteria, a missing decision added to the documents. A fix to the task file is a
comment too; a decision goes in a pull request of its own. The role that takes the task next
records the miss, its cause and the fix under Notes, raises the Misses field and sets the task to
In progress. The [Questions](#questions) table gives the fix for the cause.

After a miss, planning reviews the task's expected stops and size: it may name a judgment call or
an action the task missed, split the task, or make it a Developer task.

When the same kind of miss happens again, planning considers a fix beyond the task: a principle, a
check, better tooling, or simpler tasks. It doesn't wait for the retro, which sees the misses again
in its numbers.

When the implementer finds an acceptance test that looks wrong, it asks a blocking question and the
task goes to Waiting. This holds during test approval and later while implementing. The developer
looks into it and sets the cause: an unclear task, a wrong test or a wrong implementation. The
[Questions](#questions) table gives the fix for each.

A wrong test found only while implementing also shows that test approval missed it.

A problem found after a task is Done gets a new task. The archived task stays a record of what was
accepted. It gains a note pointing to the new task.

## Chores

A chore is a change that adds no behavior at a boundary. Examples are a typo, a dependency bump, a
refactor, or a bug fix where the documents or existing checks already say what is right. A chore
has no task file and no build roles:

1. The navigator makes the change on its own branch.
2. A bug fix adds a regression test that fails before the fix.
3. All project checks pass.
4. The pull request says that the change is a chore, and why.

The navigator decides that a change is a chore. The developer can overrule that at PR review, and
the change then becomes a task. A change that touches a contract, the data model, or anything
irreversible is never a chore. If a chore turns out to touch one, the navigator stops and captures
it as a Draft task.

## Further reading

- [docs/principles.md](docs/principles.md): the ground rules behind the workflow.
- [templates/](templates/): the files the loop needs to run.

## Credits

Inspired by WS.Eng's write-up of its agent platform, by Șerban Petrescu at Trilogy:
[wseng.ai](https://wseng.ai/). The decision records follow
[MADR 4.0](https://adr.github.io/madr/). What was taken, adapted, added and left out, and the other
sources: [docs/origins.md](docs/origins.md).
