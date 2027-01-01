# Hub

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

## Framing

Framing is the hub's only step: the Alignment pillar applied to the whole product. It decides
which [projects](terms.md#project) the product needs, what each one covers, and which project owns
new work. Framing for a new product ends when each project has its first handoff.
Framing for new work ends when each project the work touches has its handoff.

Framing questions the developer the way [discovery](discovery.md) does, and records its decisions in
the hub's `docs/decisions.md`. Before a project's first handoff, Framing asks whether an existing
product or service could cover that project instead: build or buy.

## Handoffs

A [handoff](terms.md#handoff) is labeled `handoff`, and its body is written from
[templates/handoff.md](../templates/handoff.md). The developer creates the project's repository, and
the first handoff is its first issue. A later handoff carries a feature or rule agreed in the hub.

Nobody edits a handoff's body after it is opened. Questions about it are comments on the issue,
and the hub answers there. An answer that changes what the hub asks for is a new handoff.

The project's discovery absorbs a handoff into the project's own documents, in its own words, and
settles what it leaves open. The document that absorbs it links to the issue, and the pull request
that updates the documents closes it. The issues stay as the record of what the hub asked for.

## Rules

1. **What, not why.** A handoff passes on a requirement, never the hub's reason for it. The
   project's decisions then rest on its own requirements, not on concerns it can't see.
2. **Stands alone.** A project names no hub concern and no sibling project, only roles such as
   "a clinic".
3. **Who and what, never how.** The hub decides which project owns a need and what it must do. The
   project's discovery decides how. When a topic is agreed for one project, or needs detail inside
   one project, the navigator says so and proposes a handoff.
4. **Spikes stay in the hub.** The hub can write a [spike](terms.md#spike). Once it has given its
   value, the navigator records the lesson and proposes deleting it.

## Between hub and projects

Work and questions pass between hub and project only on issue trackers. Handoffs and questions live
on the project's repository, and intake issues on the hub's. The hub has a repository of its own,
which may be private, and each project's `AGENTS.md` names it.

| Side | Reads | Writes |
|---|---|---|
| Project | Its own folder and its own issues; the intake issues it opened | Its own folder; questions on its own issues; intake issues on the hub's repository |
| Hub | Its own folder and its own issues; its projects' issues and pull requests, and their files where the overview needs it | Its own folder; handoffs and answers on its projects' issues; answers on intake issues |

The Hub Navigator maintains the hub's documents, and a hub may let it commit straight to the main
branch. It stays as high-level as it can, also when it looks into a project's documents or code: it
wants to know what exists and how the projects fit together, not how the code works. It changes
nothing in a project.

A project doesn't read the hub's files or a sibling's, and neither side commits to the other's. Each
project's git-ignored `.claude/settings.local.json` denies `Read` and `Edit` on the other folders,
by absolute path, and the hub's denies `Edit` on the projects'. These rules guard against mistakes;
they don't enforce the separation. They block the file tools and the file commands Claude Code
recognizes in Bash, such as `cat`. A script or a recursive search can still read the other folders.

When a project needs something its handoffs don't settle, it assumes what a team in the industry
would. It records the assumption as a decision with the status Inferred. Where no fair assumption
exists, it records an Open decision and asks the hub. The question is a comment on the handoff it
concerns, or else a new issue labeled `question`. The navigator writes the question so it stands
alone. The Open decision names the issue, and becomes Agreed once the hub's answer is absorbed.

A product question doesn't fit a `question` issue: the project would ask whether it should exist,
and it can't name the alternative. The navigator stops that topic, says it is hub work, and opens
an [intake](#intake) issue. The project keeps working on its handoffs until the hub decides; a new
handoff carries the decision.

Project work can also turn up material that belongs in one of the hub's buckets, such as a pricing
idea or a cost concern. The navigator names it and opens an intake issue, the same way.

## Intake

An intake issue sends the hub what a project doesn't own: a product question, material for one of
the hub's buckets, or work that turned out to belong elsewhere. It is labeled `intake` on the hub's
repository, and its body is written from [templates/intake.md](../templates/intake.md). The
project's navigator opens it without waiting for the developer, and names it to the developer in
the session. Like a question, it stands alone.

The hub's navigator lists the open intake issues at the start of each hub session, and takes each
to Framing or asks the developer about it. Framing closes the issue with what it became:

- **Hub material:** the hub writes it into its own documents, in its own words. The pull
  request or commit that adds it closes the issue.
- **A need for a project:** a handoff, to an existing project or a new one.
- **Declined:** a comment with the reason.

Work that leaves a project doesn't cross through the hub. Framing decides who owns the work and
what it must do, and a description is enough for that: what the work does, who uses it, its size,
and where it is in the project, by path and commit. The hub asks in a comment when it needs more.
When the work goes to another project, moving its code is an action for the developer in the
receiving project's first task, since only the developer works in both repositories. The handoff
says that existing code comes with it, without naming where from. Once the move is merged, the
source project removes the work in a chore that links the intake issue.
