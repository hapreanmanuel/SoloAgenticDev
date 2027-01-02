# Origins

SoloAgenticDev started from WS.Eng's essays and operating journal at [wseng.ai](https://wseng.ai/),
about twenty engineers shipping about a thousand agent-made pull requests a week on an in-house
platform called Nex.

## Taken

| Idea | At WS.Eng |
|---|---|
| Plan before code, with a line estimate | Every ticket starts as a plan; a plan without an estimate is refused |
| Scope ceiling | Work stops when a change grows past twice its estimate |
| Conventions as build failures | Lint and custom rules replaced written instructions the agent ignored |
| Checks are code | Every guardrail has its own test; a block names the safe command |
| Prune unused rules | Rules with no catches in 30 days are deleted, except guards on irreversible actions |
| Independent review | Reviewers differ from the writer, ideally on a different model |
| Review that remembers | Later rounds settle earlier findings and review only the new diff |
| Evidence | A test task attaches screenshots, logs and outputs to every change |
| Verify before claiming done | Run the check that would prove the claim wrong |
| Human acceptance | Only a human act accepts work |
| State outside the agent | The agent's machine is disposable; the task's state is not |
| One home per decision | Duplicated decisions across documents cost review rounds |
| Size budgets for instructions | Agent instructions doubled in three months until CI capped them |

## Adapted

| At WS.Eng | Here | Why |
|---|---|---|
| Humans stopped reading diffs | The developer reviews every change until trust is earned | A solo developer's volume is readable |
| Acceptance by standing grants and rules | The developer merges | Merging is already a human act |
| One event, one task, one cloud VM | One task, one focused agent | Same goal, local tools |
| Milestone loops starting child tickets | Features split into tasks | Same structure without the automation |
| Engineers owning product verticals | Each task names where it needs the developer | One person owns everything |
| Upkeep loops on a schedule | Periodic audit of rules | Fewer rules, less churn |
| Live environment per pull request | Evidence from tests and local runs | Infrastructure cost |

## Added

| Idea | Why |
|---|---|
| Ready as a gate checked by an agent | Holds the developer's part to the same standard |
| Stops and stated defaults | An agent keeps working without guessing on what matters |
| Fix at the source, sorted by cause | Turns each miss into a better task, rule or doc |
| A separate test writer before the implementer | The code's author never writes the tests that judge it |
| Discovery in a fixed order, with a skeptical reviewer | Matches how a solo project starts, and tests each decision before it is written |
| Hub, Framing and handoffs | One product can span several codebases, each kept to its own scope |
| Objectives and decisions checked for a second reading | An objective read two ways led a decision the wrong way |
| Build or buy before a project's first handoff | Discovery found an existing product that would replace a whole project |
| A CI check on the decision log | Rules such as one decision per entry held only while someone remembered them |
| A decision log that states the current agreement, with contradictions fixed when found | In design, decisions change daily; references to stale entries sent the developer searching for the latest state |
| Decision IDs that start with their area | At a hundred decisions, bare numbers in chat were hard to tell apart from task numbers and other figures |
| Long documents read in parts, by their headings or index | A decision log of several thousand lines took a large share of every session's context |
| An architecture overview that grows each round, reviewed as a solution architect | A hundred decisions without a map lost the system's shape; the overview came only after discovery |
| Decisions left Open until the work reaches them, and values Inferred until measured | Values chosen before any measurement were reversed the same day |
| Short entries for small choices | Values and standard practice each cost a full entry to write and review |
| Build roles any agent tool can take, with a Tested status between them | The developer works with more than one agent tool and wants to hand either role, or a whole task, to either one |
| Guidelines for shaping tasks and for readable code and tests, with editable defaults | The developer wants defaults to start from, with few rules enforced; tests are the first place a reader looks to understand the code |
| Decisions recorded in any step | Planning found choices discovery never reached; a discovery round for four small choices would be ceremony |
| A separate review proposed for tasks and chores, at low effort by default | Reviews by a fresh agent found real gaps in chores that had passed every check, and bugs in tasks whose approved tests all passed |
| Tests and review set by risk level; cycles, retros and task files optional | Tests first for everything was too much ceremony for games that should ship fast, and its tests became costly to maintain |
| A signature with its cost on every plan, review and pull request | Four tools worked on one product from one GitHub account; dollars at list price combine model, effort and size, and mean the same in each |
| Agents build on each other's reported checks | A retro found that the navigator had repeated full checks without need |
| Work another tool can take over at any point | Tools ran out of usage in the middle of tasks |
| A navigator that hands code and its review to other agents | Its session filled with details of the code and lost the overview; a handed-over chore also has to be written down clearly |
| One goal per navigator session, and a pause before exploring turns into a large change | Reading the code led to a refactor that cost more than expected, and what the session had learned lived only in the chat |

## Left out

| At WS.Eng | Why |
|---|---|
| Cloud microVMs per conversation | A local setup covers one developer |
| Multi-model review panels on every change | Cost; one independent test writer instead |
| Chat bots, reply lints, rooms | Team communication problems |
| Daily release train | Decided per project, once there is a production |
| Metrics and scorecards | No history yet to compare against |
| Nightly memory consolidation | Not needed at this size yet |

## Other sources

| Source | Taken | Left out |
|---|---|---|
| [ASD-STE100 Simplified Technical English](https://www.asd-ste100.org/) | Four writing rules: one term per meaning, one item per line, active voice, short sentences | The controlled dictionary and the full rule set; an agent's misreadings come from ambiguity, not from uncommon words |
| [danyuchn/asd-ste100-skill](https://github.com/danyuchn/asd-ste100-skill) | The rule to keep certainty as stated. Its plugin works as a companion: it rewrites text on request, and its linter is ready if prose ever needs a check | Its other structural rules, and bundling it into this plugin; our rules apply while writing, its skill rewrites afterwards |
| [MADR 4.0](https://adr.github.io/madr/), Markdown Architectural Decision Records | The decision template and its section names, so a reader who knows MADR reads the log without a guide; "Chosen option: X, because Y"; Good and Bad consequences; optional Confirmation | Per-option pros and cons, replaced by one table of options against the decision drivers; its status values and front matter |
| [Documenting Architecture Decisions](https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions), Michael Nygard | Numbered records in the order they are written | Numbers that never change: here a number counts within its area, and a decision that moves to another area takes a new ID, with its citations updated in the same change. Fixed records: a reversed decision kept as written and marked superseded. Here an entry states the current agreement and git holds its history, so every citation lands on what holds now. Also the separate Decision and Consequences headings, covered by MADR's |
| [Y-statements](https://socadk.github.io/design-practice-repository/artifact-templates/DPR-ArchitecturalDecisionRecordYForm), Olaf Zimmermann | The Summary line: the choice, what it was chosen over, what it gives and what it costs, in two or three short sentences | The single long sentence |
| [Rust RFC template](https://github.com/rust-lang/rfcs/blob/master/0000-template.md) | A section of its own for sources, as its Prior art | The rest of the RFC process, built for a community |
