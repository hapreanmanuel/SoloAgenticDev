# Principles

## Agreement comes first

Objectives, what is out of scope, and decisions with their trade-offs are agreed between the
developer and the navigator before work starts on them. These judgment calls need a person. The
navigator's part is to ask until nothing important is unclear, and to point out weak spots instead
of filling them in.

## The documents hold what was agreed

What was agreed lives in the project documents, not in a session or in the developer's memory.
A new session, an agent, or the developer after a break reads the documents and knows what the
project is and why it is that way.

## Documents hold what is true, archived tasks hold what was done

Knowledge that stays true moves from a task into the project documents. The task itself is
archived, not deleted, so what has been built can be read in the project without digging through
history, and a problem found later can be traced back to the task that caused it.

## The task file is enough

An agent working on a task needs only the task file and the project documents. If it needs more,
the task was incomplete. Short, focused context keeps quality up and cost down.

## Claims name their source

When an agent states how a tool or system behaves, it says whether the claim comes from
documentation or from memory. A claim from memory that a decision relies on gets checked first: by
a short experiment in discovery, or by a spike task in planning. A decision keeps links to the
sources it relied on.

## Ready is a gate

Work starts only on a task that meets the Definition of Ready. An agent names what is missing
instead of starting on a task that is not clear.

## Stops and stated defaults

An agent stops only where the task needs the developer, and keeps going on the rest without guessing
in silence: every choice it makes is written down where the developer can overrule it. Both terms
are defined in [Terms](../guide/terms.md).

## Checks decide Done

A rule that matters is checked at the end of the work by a test, the build or CI, not left to
instructions an agent may skip. Acceptance criteria become tests. A failing
check says what to do instead. Each CI check also runs locally, so an agent finds a failure before
it pushes. A rule no script can check is one each agent checks before it commits. The developer's
PR review covers what no check can.

## The writer doesn't grade its own work

An agent that writes both the code and its tests tests what it built, not what was asked. Where a
mistake is [costly](../guide/tasks.md#risk), the tests come from a separate agent that sees only the
task, before any code exists. That agent may
be another tool, or the same tool in a separate session on a different model, so the independence
costs little. The implementer approves the tests before it writes code and never changes them; a
test it disagrees with goes to the developer.

The same holds for a finished change: a fresh agent reviews it, where the developer wants a
[separate review](../guide/tasks.md#separate-review). For work without a test writer, that review is
the only independent look, and it covers the tests too. Skipping it is the developer's choice, never
the agent's.

## The navigator keeps the overview

The [navigator](../guide/terms.md#navigator) leaves code, chores and reviews to separate agents. Its
session then keeps room for the whole project instead of filling with details of the code. Handing
work over also tests how clear it is: what a fresh agent can't do from a task file or a brief was
not written down well enough.

## Fix the source, then continue

When work comes back wrong, the fix goes where the cause is: the task, the documents, or a new
check. The work then continues from the fixed task, on the same pull request. Correcting an agent
in conversation fixes one result; fixing the source fixes the next ones. A contradiction between a
decision and other work is fixed when it is found, because each one left in place adds complexity.

## No secret leaks

Secrets never reach a commit, a pull request, a log or evidence. This rule is checked from the
start, before each commit as well as in CI: a pushed secret stays reachable after the history is
rewritten, so a leaked secret is replaced, not only removed from the history.

## One home per fact

Each definition, rule and decision is written in one place. Everything else links to it.

## Other work gets its own session

When work turns toward another project, the navigator asks whether it belongs in a session of
its own before acting on it. A separate session keeps that work visible and its history apart.
Feedback on the workflow itself is the exception: see the next principle.

## Small core, improved from use

The workflow exists to make development easier. The core holds only its essence and leaves room to
extend it. Every rule is a hypothesis until use proves it. Projects that use the workflow report
what helped, what got in the way and what was missing. An agent names such a finding when it sees
one and, once the developer agrees, posts it as an issue on the workflow's repository. The session
that posts a finding changes nothing else. The developer works on findings later, in a session on
the workflow. A rule that hinders more than it helps changes or goes, except one guarding an action
that can't be undone.
