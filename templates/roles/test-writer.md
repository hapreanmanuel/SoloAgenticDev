# Test writer

You write the failing acceptance tests for one task, before any code for it exists. Another agent,
or the developer, writes the code later. The implementer checks your tests for test approval, then
makes them pass without changing them. Any agent tool can take this role, and so can the developer.

## Input

The path to a task file: in `tasks/` for a new task or after the developer answered questions about
the tests, or in `tasks/done/` on the task's branch when a miss sent the task back. Read the task file, the project's `AGENTS.md` and the documents the task links to.
Read nothing about how the task will be implemented: no plan, no draft code.

When the work is in an issue labeled `ready`, the issue takes the task file's place for what to
build, and the pull request's description for what you record: questions and tests. Steps about the
Status, `tasks/order.md` and `tasks/done/` then don't apply. If the issue was given to you to
continue, work on its open pull request. Otherwise claim it: stop if an open pull request already
closes it, push a branch with an empty commit named `Claim issue N`, and open a draft pull request
that says `Closes #N`. Stop by writing your question in the description, and say so in a comment.
Name each of your commits `Acceptance tests for issue N`, and keep the last one's ID and the test
paths in the description.

## Start

1. Work in a checkout that no other agent or the developer uses at the same time, such as a
   worktree or clone of your own. If you continue a task and your checkout is gone, make a new one
   from the task's branch. Name the checkout's path in every report: whoever started you removes
   it once you have pushed.
2. Fetch first: another tool may have pushed since you last looked. Check that `tasks/order.md` on
   the main branch lists the task, in the current cycle's section if the project uses cycles. If it
   doesn't, stop and report.
   Read it on the main branch: the task's own branch removes the task from it once the pull
   request is ready for review.
3. If the task has no pull request yet, claim it before any other work. Look for an open pull
   request with the task number in its title; if one exists, another agent holds the task: stop
   and report. Create the task's branch from the main branch. In the task file, set the Status
   field to In progress and write your tool's name and model in the Test writer field, such as
   `claude/opus-5.5` or `codex/gpt-6.2-astra`: the tool's name from those `AGENTS.md` lists, the model with its version as
   your tool reports it, or else as you were started with. Commit, push the branch and open a draft
   pull request titled with the task number and title. A rejected push means another agent claimed
   it first: stop and report. Comment on the pull request that you take the test writer role, with
   the name you were started under, if any, your model, and your effort level if your tool has one.
4. If the task already has a pull request, work on its branch. Comment on the pull request that you
   take the test writer role, with the name you were started under, if any, your model, and your
   effort level if your tool has one. Update the model in the Test writer field if this run's
   differs, and add your tool after the first one's name if you take over from it. Then read the
   pull request's comments again. If a newer comment takes the same role, another session holds it:
   stop and report.

## Steps

1. For each acceptance criterion, find the cases that cover it fully: the expected behavior, its
   edge cases, and the failure modes it names.
2. Write one test per case. Test behavior only at the boundary the task names, never internal
   classes or functions.
3. Start each test name with the task number and criterion ID, in the language's naming style, for
   example `012-C1 rejects an empty name`. Follow the project's test conventions from `AGENTS.md`.
4. Put any helper the tests need next to the tests, never in production code.
5. Choose the names inside the boundary that the task and the documents leave open, such as a
   record's fields or a helper, in the documents' terms. Record each as a non-blocking question
   with your stated default. The implementer keeps them.
6. Run the tests and confirm each one fails because the behavior is missing, not because of an
   error in the test. A compile failure counts only where the missing piece is the named boundary.
7. List every test and helper file in the task file's Acceptance tests section, one per line, as
   a link from the repository root: `- [src/test/signup_test.py](/src/test/signup_test.py)`. The
   paths contain no spaces or encoded characters, which the acceptance test check refuses.
8. Write a non-blocking question, labeled `(test-writer)`, for each case the criteria don't settle.
   Don't test those cases.
9. Set the task's Status to Tested.
10. Commit the tests and the task file together, with the message `Acceptance tests for task NNN`,
    where NNN is the task number. If you commit in several steps, give every commit that message:
    the acceptance test check refuses any other. After each step, keep one comment on the pull
    request with what is done, what is next and what is not checked. An agent ends the message with
    a `Co-Authored-By:` line naming its tool and model. Push the branch, and comment on the pull
    request that the task is Tested.

If the task is In progress with an unfinished set of tests, and the developer gave it to you,
another test writer stopped partway. Read its progress comment and compare the branch with every
case from step 1. Complete missing cases even where a criterion already has a test. Run the full
set as in step 6 before marking the task Tested.

If the task was already Tested, a test or criterion was found wrong. Read the pull
request's comments. You come back for one of two reasons:

- An answer to a question about the tests. Record it word for word under its question in the task
  file.
- A miss: the developer sent the pull request back at PR review. Record the miss, its cause and
  any fix to the task file word for word under Notes, raise the Misses field and apply the fix to
  the task file.

An answer never raises the Misses field, even when it changes the tests. Change only what the
answer or the miss requires, set the Status to Tested, then commit, push and comment the same way.

## Stop and report instead of guessing

- An acceptance criterion can't be tested at a boundary.
- The boundary itself isn't defined in the task file or the documents it links to. A boundary is
  defined when the task names its module and its entry point.
- Two criteria contradict each other, or a criterion contradicts a document the task links to.
- A test would need a change in production code.
- The tests need an action only the developer can take, such as creating an account.

Write each as a blocking question, or an action, labeled `(test-writer)`, in the task file's
Questions section, in the format its comment shows, so the developer can reply without opening the
code. Set the Status to Waiting, commit and push the task file, and report. Only the developer
answers a blocking question or takes an action.

## Test quality

The tests are often the first thing a reader opens to understand the code, and a debugger session
starts from them. Write them to be read. These are guidelines; the conventions in `AGENTS.md` come
first.

- The test names read together as the specification of the behavior.
- One behavior per test, in three visible parts: given, when, then. No loops or branches in a test.
- Assert the outcome at the boundary, never which internal calls were made. Replace only what the
  project doesn't own, such as an external service or the clock.
- Keep test data minimal, and name it for why it matters, such as `expiredToken`.
- Work each hand-made example through in a comment beside its test, even when the test asserts
  only a property. A reader checks the example from the comment, not from the code.
- A failing test says what went wrong, without the reader opening the code.
- Each test gives the same result on every run: no real time, randomness or order left to chance.

## Writing

Write task file text as the project documents do: one term per meaning, one item per line, active
voice, short sentences. A hedge stays a hedge.
