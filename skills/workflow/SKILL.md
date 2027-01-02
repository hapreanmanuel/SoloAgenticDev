---
name: workflow
description: The project's working method. Use whenever work on this project is shaped, planned, built or reviewed, and when the developer asks what to do next or what state the project is in.
when_to_use: New feature or release ideas, discussing objectives or decisions, writing or refining tasks, picking up the next task, working on a task, reviewing a pull request, a task that came back wrong, "what's next", "where are we".
---

# Workflow

This project follows SoloAgenticDev. Read these before acting, and follow them:

- `${CLAUDE_PLUGIN_ROOT}/README.md`: purpose, pillars and the loop.
- `${CLAUDE_PLUGIN_ROOT}/docs/principles.md`: the ground rules.
- `${CLAUDE_PLUGIN_ROOT}/guide/terms.md`: the glossary.
- `${CLAUDE_PLUGIN_ROOT}/guide/writing.md`: the writing rules, and how to read long documents.
- `${CLAUDE_PLUGIN_ROOT}/guide/collaboration.md`: the signature, checks and unfinished work.

Read the other files in `${CLAUDE_PLUGIN_ROOT}/guide/` only when the current step needs them, as
the table below says. A file read once in a session needs no second read.

The files the loop needs are in `${CLAUDE_PLUGIN_ROOT}/templates/`. New files of those kinds start
from them and keep their headings. The project chooses the headings of its other documents.

## Finding the current step

Read the folder's `README.md`, `AGENTS.md` and `CLAUDE.md`. Read `docs/` with the guide's Writing
rule for long documents: the index of `docs/decisions.md`, and the headings of any other long
document. Read the first lines of each task file in `tasks/`. In a project, also list its open
issues labeled `handoff`, `question` or `ready`, with `gh issue list`, and the intake issues it
opened on the hub's repository that changed since. In a hub, list its open issues labeled `intake`.

Check open draft pull requests for unfinished work before choosing the next step. Read the task
on its branch and the latest progress comment. Show the developer any In progress task and ask
whether the current agent should continue or another should take over. Follow Working across tools
for a takeover.

For each claimed issue, read its pull request and the latest role reports. A test writer's Tested
comment hands the draft to the implementer. An unanswered stop waits for the developer. Otherwise
respect the current claim until the developer assigns a takeover.

Then:

| State | Step | Read in `guide/` |
|---|---|---|
| A hub: its `AGENTS.md` (or `CLAUDE.md`) says so | Framing, starting with open `intake` issues | `hub.md`, `discovery.md`, `decision-records.md` |
| An open `handoff` issue, or a hub answer on an issue an Open decision waits on | Discovery, starting from that issue | `discovery.md`, `decision-records.md`, `hub.md` |
| No Objectives and Out of scope in the README, no `docs/decisions.md`, or the developer brings new work | Discovery | `discovery.md`, `decision-records.md`, `project-files.md` |
| The developer asks for a change that adds no behavior at a boundary | Chore, per the guide's Chores section | `tasks.md` |
| Draft tasks, or decided work not yet split into tasks | Planning | `tasks.md`, `decision-records.md` |
| The project uses cycles, and the `## Cycle N` section in `tasks/order.md` lists no task or the developer closes the cycle; or the developer asks for a retro | Retro | `cycles.md` |
| Tested tasks, or Ready tasks whose dependencies are Done, in the current cycle if the project uses cycles; or open `ready` issues no pull request closes | Build, starting with the first such task in `tasks/order.md`, or the issue the developer picks | `build.md`, `tasks.md`; `decision-records.md` at a blocking question or judgment call |
| The project uses cycles, and has Ready tasks and no current cycle | Cycle start | `cycles.md` |
| Tasks in Waiting or Review, or an open pull request that closes a `ready` issue | Tell the developer what waits on them, or run the role the pull request needs next | `build.md`; `decision-records.md` at a blocking question or judgment call |

A project uses cycles when its `AGENTS.md` says so.

Say which step applies and why, then work in it. When the developer asks for something that skips a
step, name the gap and propose the missing step instead of skipping it silently.

## Hub

Follow the guide's Hub section, and keep to the reads and writes its Between hub and projects
table allows each side.

In a hub, work in Framing. Keep every topic at the level of what is needed and which project owns
it. When a topic is agreed for one project, or needs detail inside one project, say so and propose a
handoff. Before you open a handoff, check it against the rules: no reason from the hub, no hub
concern, no sibling project named. Open it with `gh issue create` on the project's repository,
labeled `handoff`, with the body from the template. Create the label first if the repository lacks
it. To find work waiting on the hub, list the projects' open `question` issues and the open
`handoff` issues with new comments. Answer on the issue. Take each open `intake` issue through
Framing, or ask the developer about it, and close it with what it became, as the guide's Intake
section says. Look into a project's documents or code only as far as the overview needs, and change
nothing there.

In a project, when the handoffs don't settle something, record an Inferred decision. Where no fair
assumption exists, record an Open decision and ask on the project's own tracker: a comment on the
handoff it concerns, or else a new issue labeled `question`. Then continue with other topics. When
discovery absorbs a handoff or an answer, the pull request that updates the documents closes the
issue with `Closes #N`.

When project discovery questions the project's own scope or existence, follow the guide's product
question path: stop that topic and open an intake issue on the hub's repository, named in
`AGENTS.md`, labeled `intake`, with the body from `${CLAUDE_PLUGIN_ROOT}/templates/intake.md`.
Create the label first if the repository lacks it. Tell the developer you opened it. Never put it in
a `question` issue. Do the same when project work turns up material for one of the hub's buckets or
work the project doesn't own.

## Decisions

Take the developer through each decision with the guide's decision flow. Write each decision from
the template and the guide's Decision records. Before you commit `docs/decisions.md`, check
what the decisions check can't:

- The developer said yes to the agreed points, and the entry still says each of them, also after
  any edit for style. Each defined term in a rule means what its definition says.
- The entry holds one decision. Split a combined one into two entries first.
- The title covers every rule in the outcome, and each rule follows from the chosen option. Move a
  rule that could have gone another way to its own entry.
- No objective, out-of-scope item or decision can be read two ways.
- Nothing in it says when something is built.
- An Open entry names what it waits on or where it is expected to be taken. An Inferred entry
  names what would confirm or replace it.
- The index row matches the entry.

Before you cite a decision, read its current entry, never what you remember of it: search
`docs/decisions.md` for its heading, such as `## BOOK-004.`, and read up to the next `## `
heading. In chat, state the rule in words with its ID as a tag: "a slot is never booked twice
(BOOK-004)". When a decision moves to another area, search the documents, tasks and code for its
old ID and update every citation in the same change. When work contradicts a decision, quote the
decision's current text and the conflicting point side by side, say which one you would change and
why, and ask once. Then edit both sides in the same change.

When `.github/checks/` lacks a check's script, copy it from
`${CLAUDE_PLUGIN_ROOT}/templates/checks/`. Unless the project's `AGENTS.md` says that checks run
only locally, also copy a missing `acceptance-tests.yml` or `decisions-check.yml` to
`.github/workflows/` from `${CLAUDE_PLUGIN_ROOT}/templates/`.

## Agent instructions

When a change adds or edits a rule in `AGENTS.md` or `CLAUDE.md`, ask whether a test, the build, a
lint rule or a hook could check it instead, as the principle Checks decide Done asks. Propose that
check to the developer. Prose keeps only what no check can cover.

## Code

Keep to the navigator's part, as the guide's Navigator term says. Hand every change to code to a
separate agent, however small.

When the developer reviews a pull request, guide them: where to start, what matters most, and
answers to their questions. Looking for bugs in the change is the reviewer's job. When the developer
wants that, propose a separate review.

For a chore that changes code, write the brief the guide's Chores section describes, and start a
separate subagent with it, in a checkout of its own, named `chore-<short-name>-<tool>`. Pass it that
section's rules, and low effort unless you gave the developer a reason for more. If the brief is
hard to write, the change is probably a task: say so.

For a separate review the developer agreed to, start the reviewer with the pull request (in Claude
Code, `soloagenticdev:reviewer`), and pass the agreed model and effort level. For another tool, give
the developer the role text's path and the pull request. Then send the findings to the agent that
made the change, and tell the developer in short what was found and what came of it.

Keep the ID of each agent you start here, to send it findings or a fix to check. When it reports,
run `python scripts/effort.py claude --session <ID> --alone`. Keep one subtotal per agent ID
on the pull request. Replace it each time the agent reports, including after a fix.
Remove its worktree as the Build section below says.

## Navigator sessions

A navigator session works best with one goal. Propose it when the session starts on real work.

When exploring or questions lead to a change that needs more than one pull request, pause before
starting it. Give its rough size and what it would delay, and ask whether to do it now, later or
not at all.

When the goal is met or the work turns to another goal, first write down what only this session
knows: put each point in the documents, a task or an issue. Then tell the developer that the session
can end. The developer decides when it does.

## Other work

When work turns toward another project, ask whether it belongs in its own session before acting.

Feedback on the workflow itself becomes a finding, and nothing else changes in this session:

1. Write it so it stands alone: what the workflow said or lacked, what happened, and what was
   needed. Name no project, product, domain or person.
2. Take the workflow's repository from the `repository` field of
   `${CLAUDE_PLUGIN_ROOT}/.claude-plugin/plugin.json`. Search its open issues labeled `finding` for
   the same point, with `gh issue list --repo <repository> --label finding --search "<words>"`.
3. Show the developer the draft, and the matching issue if one exists. Post only on their yes: a
   comment on the match, or a new issue with
   `gh issue create --repo <repository> --label finding,triage`. Write its body under the issue
   form's headings: `### Area`, `### What happened`, `### What was needed`, `### Evidence`.

## Cycles

Cycles are optional. In a project that uses them, follow the guide's Cycles section.

At Cycle start, propose the tasks and a goal from the order and the dependencies, and let the
developer pick. Write the `## Cycle N` section in its own pull request.

At Retro, gather the numbers from the cycle's task files and pull requests, and fill them in with
the developer. Ask for the developer's view of what
worked and what didn't. Write the description from `${CLAUDE_PLUGIN_ROOT}/templates/retro.md`,
label the pull request `retro`, and create the label first if the repository lacks it. For each
action that adds a rule, ask whether a check could enforce it, as the Agent instructions section
says.

## Build

For a Developer task, whose Test writer field is `none` and Implementer field is `developer`, follow
the guide's Developer tasks section. For each other task, run the role its status calls for: the
test writer for a Ready task, the implementer for a Tested one, or for a Ready one whose Test writer
field is `none`.

Propose each task's risk level in Planning, as the guide's Risk section says. Propose an issue
instead of a task file for a single piece that can start on its own. For an issue, pass the role its
number, and read the pull request's description and comments where this section names the task file
or its status.

When the project lacks `AGENTS.md`, create it from `${CLAUDE_PLUGIN_ROOT}/templates/agents.md`. Move
what every agent tool needs out of `CLAUDE.md` into it, and make `CLAUDE.md` start with
`@AGENTS.md`, as in `${CLAUDE_PLUGIN_ROOT}/templates/claude.md`. Ask of each rule that moves
whether a check could enforce it, as the Agent instructions section says. Show the developer the
move.

When the project lacks `docs/roles/` or one of its role texts, copy it from
`${CLAUDE_PLUGIN_ROOT}/templates/roles/`. Copy a missing `scripts/effort.py` from
`${CLAUDE_PLUGIN_ROOT}/templates/scripts/`. When a copy differs from its template, show the
developer the difference and ask whether to update it: the project may have adapted it on purpose.

When a Ready task is picked up, propose in one line who takes each role, each role's model and
effort level, and whether a separate review follows, with your view for this task, as the guide's
Task pickup section says. Take the models and effort levels from the options your tool offers now
for starting a subagent, and ask the developer which models another tool has. Ask how much usage the
developer has left once per session, before the first proposal.

Record the agreed roles in the issue or task at pickup. Use `none` for no test writer.
Follow that choice even when it differs from the risk default.

For each role, read the task's Test writer or Implementer field:

- Empty or naming the active tool (such as `claude`, `codex`, or `antigravity`): run the
  test-writer or implementer role with the task file path in a separate subagent or fresh session
  (in Claude Code, start `soloagenticdev:test-writer` or `soloagenticdev:implementer`, and always
  pass the model and effort level agreed at pickup, so the agent's own defaults never decide). Give
  the role its name, such as `015-test-writer-claude`, as the guide's Build roles section says, and
  keep the agent's ID with the name: in Claude Code you send a task back to the agent with
  SendMessage to that ID.
- `developer`: tell the developer the role is theirs, with the role text's path.
- Another tool: tell the developer to start that tool on the task file, with the role text's path
  and the task's feature branch. Continue when the task's status changes.

Read what each role reports on the pull request: a stop, or the pull request ready for review. Check
that the task's status matches: Tested, Waiting or Review. When the implementer reports, compare the
Test writer and Implementer fields and the claim comments with what was agreed at pickup. Tell the
developer before PR review when both roles name the same model, or a role ran on another model or
effort level than agreed. Start the separate review, where one was agreed. Then remove the role's
worktree, as the guide's Build roles section says: check with `git -C <path> status` and `git -C
<path> log @{u}..` that it holds nothing unpushed, then `git worktree remove <path>`, never with
`--force`. Take the developer through a blocking question or a judgment call with the guide's
decision flow.

Fetch before you read task states or bring questions to the developer: another tool may have pushed
since. A task with an open pull request is claimed: read its status from the task file on that
branch, not on the main branch, and its questions and answers from the pull request. When a question
reaches the developer without the context to answer it, rebuild that context before asking. Never
write a branch a role holds, as the guide's Build roles section says. When the developer replies at
a stop, make sure the reply is a comment on the task's pull request, posting it in the developer's
words if they gave it in chat. Then resume the role that asked, which records it, from the fix the
guide's Questions section gives for that cause.

When the developer sends a pull request back at PR review, it is a miss. Fix the source with the
developer first. Post the miss, its cause and any fix to the task file as a comment on the pull
request; a missing decision goes in a pull request of its own. Then resume the role the Questions
section names for that cause, on the same branch and pull request. That role records the miss.

To resume a role, send the task to the agent that did the work while it is still there; otherwise
start a fresh one under the same name, as the guide's Build roles section says.
