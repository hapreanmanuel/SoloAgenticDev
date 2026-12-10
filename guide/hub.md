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
which projects the product needs, what each one covers, and which project owns new work. A project
is one codebase that would be run by a separate team or organization in the industry, and that
makes sense on its own. Framing for a new product ends when each project has its first handoff.
Framing for new work ends when each project the work touches has its handoff.

Framing questions the developer the way discovery does: one topic at a time, each objective
and out-of-scope item checked for more than one reading, one decision per entry in the hub's
`docs/decisions.md`. Before a project's first handoff, Framing asks whether an existing product or
service could cover that project instead: build or buy.

## Handoffs

A handoff passes work from the hub to a project. It is an issue on the project's repository,
labeled `handoff`, with its body written from [templates/handoff.md](../templates/handoff.md). The
developer creates the project's repository, and the first handoff is its first issue. A later
handoff carries a feature or rule agreed in the hub.

Nobody edits a handoff's body after it is opened. Questions about it are comments on the issue,
and the hub answers there. An answer that changes what the hub asks for is a new handoff.

The project's discovery absorbs a handoff into the project's own documents, in its own words, and
settles what it leaves open. The document that absorbs it links to the issue, and the pull request
that updates the documents closes it. The issues stay as the record of what the hub asked for.

## Rules

1. **What, not why.** A handoff passes on a requirement, never the hub's reason for it. The
   project's decisions then rest on its own requirements, not on concerns it can't see.
2. **Stands alone.** A project names no hub concern and no sibling project, only roles such as
   "a game studio".
3. **Who and what, never how.** The hub decides which project owns a need and what it must do. The
   project's discovery decides how. When a topic is agreed for one project, or needs detail inside
   one project, the navigator says so and proposes a handoff.
4. **Spikes are throwaway.** The hub can write a spike. It stays in the hub until it has given its
   value. The navigator then records the lesson and proposes deleting it.

## Between hub and projects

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
