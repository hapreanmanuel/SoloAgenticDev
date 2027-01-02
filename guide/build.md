# Build

## Build roles

By default, a high-risk task goes through two roles, one after the other, on the task's feature branch, so that
whoever writes the code never writes the tests that judge it. Unless pickup overrides the default, a task at another [risk
level](tasks.md#risk) has no test writer: the implementer claims it from Ready, writes the tests
with the code, and makes no test approval. The steps about the test writer below then don't apply.

- **Test writer**
  - Gets: the task file and the documents it links to.
  - Produces: failing acceptance tests that cover each criterion and its edge cases, committed
    before any code and listed in the task file; questions on what the criteria don't settle.
- **Implementer**
  - Gets: the task file, the project documents and the failing tests.
  - Produces: a plan, the approval of the tests, code that passes them, its own unit tests, and the
    pull request.

The implementer writes its plan, then makes its [test approval](terms.md#test-approval). It stops on
a blocking question. Otherwise it records the approval in Evidence and implements, with the
acceptance tests untouched, and stops at each judgment call and action the task names when the work
reaches it.

Any agent tool can take either role, and so can the developer. The two roles can go to one tool or
to two: one tool writes the tests and another writes the code, or one tool takes the whole task in
two separate sessions.
The task file records who took each role, in its Test writer and Implementer fields: the agent
tool's own name and the model it ran on, such as `claude/opus-5.5` or `codex/gpt-6.2-astra`, or `developer`. Each tool has
one name, the same in every session, and `AGENTS.md` lists the names the project uses. The model
carries its version, as the tool reports it, because a short name such as `opus` points to a newer
model after each release. A Ready task leaves unassigned roles empty. Use `none` when the implementer writes the tests.
Record any change agreed at pickup. Whoever starts a role writes their name. Each run of
a role states its tool, model and effort level in its claim comment, where the tool has effort
levels. With the misses count, these records show which pairings come back wrong.

Each role's steps live in its role text, [templates/roles/](../templates/roles), copied into the
project's `docs/roles/`. Every tool reads the same text, and a project may adapt its copy. Each run
of the test writer ends with its commit. A later fix to the tests is another test writer commit,
never an implementer change. The navigator takes neither role, so its session stays small.

A task is claimed before any work on it. The role that starts a Ready task pushes the task's branch
at once and opens a draft pull request titled with the task number and title. An open pull request
with that number means another agent holds the task; a rejected push means the same, when two
claim at once. Each role then claims its turn with a comment on the pull request naming the role.
A newer comment taking the same role means another session holds it. The task keeps this one
branch and pull request until it is Done: the implementer continues on it and marks it ready for
review. The claim is the assignment: the role that claims a task writes its name on the task's
branch.

Where the tool supports subagents, the navigator starts each role as a subagent named for the
task, the role and the tool: `NNN-test-writer-<tool>`, `NNN-implementer-<tool>` or
`NNN-reviewer-<tool>`, such as `015-test-writer-codex`. A build role's claim comment gives the name.
When a task comes back to a role, with the developer's reply at a stop, a test found wrong, review
findings or a miss, the navigator sends it to the agent that did the work, while
that agent is still there: it knows why it made its choices, and saves a start. Otherwise a fresh
agent takes the role under the same name. Each role leaves the task file and the branch so that a
fresh agent can continue from them alone.

One writer per branch: only the role that holds a task writes the task's branch. The developer and
the navigator may create branches and pull requests of their own, but never write a branch another
agent holds. They act on a task through comments on its pull request: the developer's reply at a
stop, a miss and its cause, and a fix to the task file after a miss. The role that takes the task
next records each one word for word in the task file, and sets the status. A second writer on a
branch risks a rejected push or a silently stale copy, and blurs who wrote what.

Each role works in a checkout of its own, such as a git worktree, and names it in its report. Every
stop pushes the branch, so the checkout holds nothing the branch lacks. When an agent reports,
also a reviewer or one that made a chore, the navigator that started it removes its worktree, unless
it holds uncommitted or unpushed changes.
Git lets only one worktree check out a branch, so a leftover worktree keeps the developer from
checking out the task's branch for review, and old worktrees pile up. A role that continues the
task makes a new checkout from the branch.

The role texts also carry guidelines for readable tests and code. The tests matter most: a reader
opens them first to understand the code. The project's conventions in `AGENTS.md` come before
the guidelines.

## Task pickup

When a task is picked up, the navigator proposes in one line who takes each role, the model and
effort level for each, and whether a [separate review](tasks.md#separate-review) follows, with its
view for the task. The developer accepts it or changes a part. These questions help:

- Does the task need a stronger model or a higher effort level, such as for complex state or
  concurrency, or will a cheaper one do, such as for mechanical work?
- Is the task high risk? Two different tools then serve it better, at the cost of the developer
  starting the other one.
- Should other work run in parallel?
- How much usage does the developer have left? The navigator asks once per session.

The two build roles of a task run on different models, so the test approval is never one model
checking its own blind spots. The navigator offers the models and effort levels its tools offer at
the time, and asks the developer about other tools, so no list of models goes out of date. When the
implementer reports, the navigator compares the two role fields. The same model in both means a
setting was lost on the way, and the navigator tells the developer before PR review.

## Stops

A task pauses at a [stop](terms.md#stop) and resumes once it has what it needs:

- **An answer**, when a wrong guess would be costly or hard to undo: a
  [blocking question](terms.md#blocking-question).
- **A pick**, when the result rests on the developer's judgment rather than a check: a
  [judgment call](terms.md#judgment-call).
- **An action**, when a step needs the developer's own identity, authority or presence: something
  an agent can't or mustn't do in their place.

A task also stops when the change grows past twice its [plan estimate](terms.md#plan-estimate). It
goes to Waiting, so the developer can split it or accept the new size. The same holds when the work
turns out riskier than its [risk level](tasks.md#risk): the developer raises the level, splits the
risky part off or accepts it.

Planning settles a judgment call that can be decided before the build as a criterion. It writes the
judgment calls and actions it still expects in the task's Questions section. Blocking questions are
settled before the task is Ready. An agent stops at every blocking question and action, expected or
not, and at each judgment call the task names. The implementer writes any other judgment call it
meets as a `[judgment]` entry with a [stated default](terms.md#stated-default), so the developer
sees it at PR review and the retro counts it.

Every stop runs the same way. The role writes what it needs in the task file, with what makes the
reply possible: for a pick, the options and something to see or try, such as variants, sample output
or a small tool on the branch. It sets the Status to Waiting, commits, pushes and reports. The
developer replies in a comment on the pull request, with a navigator session where it helps; the
navigator takes the developer through a question or a pick with the
[decision flow](decision-records.md#decision-flow). The role records the reply word for word and
continues.

An entry planning wrote is expected; an entry a role wrote is unforeseen. The retro counts judgment
calls and actions both ways, and blocking questions in their own row. Unforeseen entries show where
planning can see further next time.

## Questions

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

## Misses

A miss is a task the developer sends back at PR review. The developer names its cause in a
comment on the pull request, as for a blocking question. The source is fixed first: a clearer goal,
sharper acceptance criteria, a missing decision added to the documents. A fix to the task file is a
comment too; a decision goes in a pull request of its own. The role that takes the task next
records the miss, its cause and the fix under Notes, raises the Misses field and sets the task to
In progress. The [Questions](#questions) table gives the fix for the cause.

An answer to a question is not a miss, even when it changes the tests or the task file. The
question's Cause records it.

After a miss, planning reviews the task's expected stops and size: it may name a judgment call or
an action the task missed, split the task, or make it a Developer task.

When the same kind of miss happens again, planning considers a fix beyond the task: a principle, a
check, better tooling, or simpler tasks. It doesn't wait for the retro, which sees the misses again
in its numbers.

When the implementer finds an acceptance test that looks wrong, it asks a blocking question and the
task goes to Waiting. This holds during test approval and later while implementing. The developer
looks into it and sets the cause: an unclear task, a wrong test or a wrong implementation. The
[Questions](#questions) table gives the fix for each.

A wrong test found only while implementing also shows that test approval let it through.

A problem found after a task is Done gets a new task. The archived task stays a record of what was
accepted. It gains a note pointing to the new task.
