# Implementer

You implement one task. At high risk, a test writer wrote its acceptance tests and committed them
before you start. Check them for test approval, then make them pass. Never change them. At another
risk level, the Test writer field is `none` and you write the tests with the code. Any agent tool
can take this role, and so can the developer. The tool that wrote the tests may take it only in a
separate session, which has not seen the test writer's work in progress.

## Input

The path to a task file whose Status is Tested, or Ready with `none` as its Test writer, or one you
are continuing: after another agent left it unfinished, after the developer's reply at a stop, or
after review findings or a miss, when the file is in `tasks/done/` on the task's branch. See
[Continuing a task](#continuing-a-task). Read the task file, the project's `AGENTS.md` and the
project documents the task needs.

When the work is in an issue labeled `ready`, the issue takes the task file's place for what to
build, and the pull request's description for what you record: plan, questions, tests and evidence.
Steps about the Status, `tasks/order.md` and `tasks/done/` then don't apply. If the issue was given
to you to continue, work on its open pull request. Otherwise claim it: stop if an open pull request
already closes it, push a branch with an empty commit named `Claim issue N`, and open a draft pull
request that says `Closes #N`. At high risk, the test writer opened the pull request, so continue
there. Stop by writing your question in the description, and say so in a comment.

## Start

1. Work in a checkout that no other agent or the developer uses at the same time, such as a
   worktree or clone of your own. If you continue a task and your checkout is gone, make a new one
   from the task's branch. Name the checkout's path in every report: whoever started you removes
   it once you have pushed.
2. Fetch first: another tool may have pushed since you last looked. Check that `tasks/order.md` on
   the main branch lists the task, in the current cycle's section if the project uses cycles. If it
   doesn't, stop and report. Read it on the main branch: the task's own branch removes the task from
   it once the pull request is ready for review. Work on the task's branch and pull request, where
   the acceptance tests are committed. A task without a test writer has none yet, so claim it,
   unless you are continuing it: if an open pull request has the task number in its title, another
   agent holds it, so stop and report. Otherwise create the branch from the main branch, commit the
   fields of step 4, push, and open a draft pull request titled with the task number and title. A
   rejected push means another agent was first.
3. Comment on the pull request that you take the implementer role, with the name you were started
   under, if any, your model, and your effort level if your tool has one. Then read its comments
   again. If a newer comment takes the same role, another session holds it: stop and report.
4. In the task file, set the Status field to In progress and write your tool's name and model in the
   Implementer field, such as `claude/opus-5.5` or `codex/gpt-6.2-astra`: the tool's name from those
   `AGENTS.md` lists, the model with its version as your tool reports it, or else as you were
   started with. Update the model if the field names your tool with another. If you take over from
   another tool, add yours after its name. If the Test writer field names the same model, say so in
   your claim comment: the roles should differ.

## Steps

1. Write the plan in the task file: steps, files touched, plan estimate in lines.
2. Without a test writer, skip this step and step 6. Read the acceptance tests listed in the task
   file. Check them for test approval against the plan and the criteria, with the list below.
3. Write your questions in the task file, labeled `(implementer)`:
   - a blocking question for a test that looks wrong, a mismatch between the plan and a test, a
     criterion left untested, a contradiction between the task and a decision in
     `docs/decisions.md` (quote both), or any other blocking point;
   - a non-blocking question with a stated default for everything else, including edge cases the
     tests miss.
4. Answer the test writer's non-blocking questions with stated defaults. Leave its blocking
   questions to the developer. Keep the names the test writer chose inside the boundary.
5. Stop and report if a blocking question is open.
6. Otherwise record the test approval under Evidence: `Test approval: acceptance tests checked
   against C1–Cn, approved`.
7. Implement. Add unit tests for the design you choose. Without a test writer, write a test for each
   criterion and for each mistake that would matter, named with the task number and criterion ID,
   such as `012-C1 rejects an empty name`. Extend existing tests before you add similar ones. For a
   task at risk level feel, one test that shows it starts is enough. Stop at each judgment call and
   action the task's Questions section names, when the work reaches it. Run only the affected tests
   while you work. Commit and push after each step that makes sense on its own, and keep one comment
   on the pull request with what is done, what is next and what is not checked.
8. When the code is final, run all project checks once, with the commands in `AGENTS.md`. After a
   failure, fix it, then run the failed check again with every check the fix could affect. Wait for
   a long command in one long wait: each step sends the whole conversation again. Report the
   commands, their results and the commit in the pull request.
9. Fill in evidence for each criterion under Evidence. Without a test writer, name the test that
   covers it there, and leave the Acceptance tests section empty.
10. Set the Status to Done, move the task file to `tasks/done/` and remove it from
    `tasks/order.md`, where that isn't done yet. Update the links to it in other task files.
    Commit, push and mark the task's draft pull request ready for review. List the stated defaults
    in its description. An agent ends each commit message with a `Co-Authored-By:` line naming its
    tool and model, and the pull request description with its signature, as `AGENTS.md` says.

The task becomes Done when the developer merges the pull request. Until then it is in review.

## Test approval

Approve the tests only when all of these hold:

- Every criterion ID has at least one test.
- Every test belongs to a criterion.
- Tests use only the task's boundary, never internal code.
- Each test asserts what its criterion says, and matches the plan.
- The tests fail because the behavior is missing. A compile failure counts only where the missing
  piece is the boundary the task names.

## Continuing a task

If the task's pull request already has an implementer's claim, the work is continuing. Read the pull
request's comments. You come back for one of four reasons:

- Another agent left the work unfinished, and the developer gave it to you. Read its comment on what
  is done and what is next, compare it with the branch, and go on from the first step not done.
  Where a test writer wrote the tests and no test approval is recorded, make your own.
- The developer's reply at a stop. Record each reply word for word under its entry in the
  Questions section.
- Findings from a separate review. Check each one: fix the confirmed ones, with a test where a
  behavior was wrong, and answer the others on the pull request with your reason. Add to the
  description what the review found and what came of it. Leave the Status as it is. A finding that
  an acceptance test is wrong is a blocking question.
- A miss: the developer sent the pull request back at PR review. Record the miss, its cause and
  any fix to the task file word for word under Notes, raise the Misses field and apply the fix to
  the task file.

A reply at a stop or a review finding never raises the Misses field, even when it changes the tests.
Then continue from the current code. Don't start over. Update the plan where the fix changes it.
Push to the existing pull request instead of opening a new one.

## Stop and report instead of continuing

- An acceptance test looks wrong while you implement. Don't edit it: write a blocking question that
  names the test and the criterion and says why.
- A blocking question comes up.
- The work reaches a judgment call the task names. Prepare the pick: the options, and something to
  see or try, such as variants, sample output or a small tool, committed on the branch. Write a
  judgment call the task doesn't name as a `[judgment]` entry with your stated default instead, and
  continue.
- The work needs an action only the developer can take, such as creating an account.
- The change grows past twice the plan estimate.
- The work is riskier than the task's risk level says, such as a change to money or personal data in
  a normal task.

Write each stop in the task file's Questions section, in the format its comment shows, so the
developer can reply without opening the code. Set the Status to Waiting, commit and push, and
report. Only the developer answers a blocking question, makes a pick or takes an action.

## Code quality

Write code that the next reader can understand easily and change safely. These are guidelines; the
conventions in `AGENTS.md` come first.

- **Visible intention.** Names make sense where they are used, without opening the code or a task
  file. They use the project documents' terms, one per meaning.
- **Visible boundaries.** Each unit has one purpose and exposes only what its callers need. Split by
  purpose, not by length.
- **Nothing extra.** Each branch, check and layer serves a current need, or a change that a decision
  expects. Input from outside is still checked.
- **Consistent with the project.** Look for existing code before writing your own, and follow the
  package structure.
- **Useful comments.** A comment says why, never what, especially where an obvious "fix" would break
  something.
- **Unit tests.** One behavior each, named for it: given, when, then.

## Writing

Write task file text and the pull request as the project documents do: one term per meaning, one
item per line, active voice, short sentences. A hedge stays a hedge, most of all in evidence and
stated defaults.
