# SoloAgenticDev

A workflow for one developer building software with coding agents, packaged as a Claude Code
plugin with build roles any agent tool can take via `AGENTS.md`.
It gives each project a structure to follow and standard files for every stage of its life.

## Purpose

A solo developer working with coding agents plays every role at once: product owner, analyst,
architect and QA. Without structure, what was agreed lives in the developer's head and in whatever
one session remembers. New sessions spend their start rebuilding the same understanding, and long
sessions grow costly. When a task is vague, an agent working alone is more likely to fail. Worse,
it may produce something that looks right and hides a flaw.

SoloAgenticDev aims to make working with coding agents more productive. It borrows from Scrum and
adapts it to agentic development. An agent takes a task alone, judged by checks, and stops only
where the task needs something the developer alone can give: an answer, a pick or an action. Each
task names the stops it expects.

## Out of scope

- Teams. The workflow assumes one developer who holds every role.
- Project management. It has no time boxes, points, velocity or reports.
- Throwaways and prototypes. The workflow is for products with an ecosystem around the code, and
  a developer applies it to them by choice.
- A fixed structure above the project. A product proposes a hub, even with one project, and adapts
  its layout.
- A replacement for CI. It adds checks to a project's CI, it doesn't provide one.

## Status

Experimental. One developer has built and used the workflow on a few projects since November
2026. Feedback is welcome as a
[finding](https://github.com/hapreanmanuel/SoloAgenticDev/issues/new?template=finding.yml).
Pull requests from others aren't accepted yet.

## Limitations

- **Changes without notice.** A project that uses the workflow may get unannounced updates, even
  drastic changes to the process. There are no versions, changelog or migration notes.
- **Shaped by one developer.** The workflow fits one developer's way of working, which may not
  match another's.
- **Claude Code first.** Any coding agent can take a task's build roles or review it. The navigator,
  which runs shaping and planning and starts the other agents, lives in a Claude Code skill that
  other tools don't load. The project's `AGENTS.md` points another tool to that skill on GitHub, but
  no other tool has run as the navigator from it yet ([#26](https://github.com/hapreanmanuel/SoloAgenticDev/issues/26)).
- **Not tested across a whole lifecycle.** No project has run through every stage yet. Parts of
  the workflow, such as cycles and retros, haven't run through real use.
- **Little support for bugs.** The workflow says little about reporting and triaging bugs. A bug
  fix runs as a [chore](guide/tasks.md#chores).
- **Broad scope.** The workflow tries to solve many problems at once and replaces tools such as a
  task board. That may be more than a solo developer needs.
- **Weak onboarding of existing projects.** Most of its structure comes from work on new projects.
  It gives little guidance for adopting a project that already has code and documents.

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
[plugin docs](https://code.claude.com/docs/en/discover-plugins).

Other agent tools take the build roles without the plugin. Copy
[templates/agents.md](templates/agents.md) to the project's `AGENTS.md` and
[templates/roles/](templates/roles/) to its `docs/roles/`, then start the tool on a task file with
its role text.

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

**Verification: done is proven, not claimed.** Acceptance criteria become tests, written before the
code where a mistake is costly, and project rules become build and CI checks. Complex tasks can
still drift from the standards over many iterations. The plan estimate flags a change that outgrows
its plan. After a miss, the task is fixed first and the work continues from it. The developer's PR
review covers what no check can. Produces: tests, checks, evidence, a pull request.

## Loop

Work in a project runs through Discovery and Planning, then through Build. A project can group its
Ready tasks in cycles, each ended by a retro; without them, it builds task after task. Discovery and
Planning run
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

        subgraph cycle["Cycle: optional, repeats"]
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
    project -. "intake issue, on the<br/>hub's tracker" .-> hub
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
  - Who: per task, a test writer agent where the [risk](guide/tasks.md#risk) is high, then an
    implementer agent, then a reviewer agent where the developer wants one; the developer does the
    PR review and merges.
  - Resolves: Definition of Done.
  - Ends when: the task is Done; in a cycle, when every task is Done or carried over to the next.
- **Retro**
  - Pillar: Verification, for the way of working.
  - Who: the developer and the Project Navigator together.
  - Resolves: what the cycle showed, and what changes because of it.
  - Ends when: the developer merges the cycle-closing pull request.

See [Cycles](guide/cycles.md) for how a cycle starts, ends and is looked back on.

Besides discovery, planning and cycles in order, the loop has five paths:

- A **stop** during build goes to the developer: an answer, a pick or an action. An answer or a pick
  often becomes a new decision. See [Stops](guide/build.md#stops).
- A **miss** at PR review sends the task back with a clearer task file, and the work continues on
  the same pull request.
- A task that is **Done** updates the project documents and moves to the archive. Later discovery
  and planning start from those documents.
- A **question** to the hub is one the project's handoffs leave open and the project can't settle
  alone. The project asks it on its own issue tracker, and the hub answers there. See
  [Between hub and projects](guide/hub.md#between-hub-and-projects).
- A **product question** challenges the project's scope or its existence, such as whether an
  existing product could replace it. It is hub work, and it reaches the hub as an intake issue.
  See [Between hub and projects](guide/hub.md#between-hub-and-projects).

The project documents hold what is true; archived tasks hold what was done.

## Guide

- [Discovery](guide/discovery.md): how discovery questions the developer, topic by topic.
- [Decision records](guide/decision-records.md): the decision flow and the rules for decisions.
- [Tasks](guide/tasks.md): task files, order, shaping, risk, work in an issue, statuses, Ready and
  Done, chores, separate review.
- [Build](guide/build.md): build roles, claiming, task pickup, stops, questions and misses.
- [Working across tools](guide/collaboration.md): the signature, checks and unfinished work.
- [Cycles](guide/cycles.md): cycle start, cycle end and the retro.
- [Hub](guide/hub.md): the hub, Framing, handoffs and intake.
- [Project files](guide/project-files.md): the documents every project has, and the file rules.
- [Writing](guide/writing.md): the writing rules for task files and project documents.
- [Terms](guide/terms.md): the glossary.
- [docs/principles.md](docs/principles.md): the ground rules behind the workflow.
- [templates/](templates/): the files the loop needs to run.

## Credits

Inspired by WS.Eng's write-up of its agent platform, by Șerban Petrescu at Trilogy:
[wseng.ai](https://wseng.ai/). The decision records follow
[MADR 4.0](https://adr.github.io/madr/). What was taken, adapted, added and left out, and the other
sources: [docs/origins.md](docs/origins.md).
