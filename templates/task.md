---
title:
status: Draft        # Draft | Ready | In progress | Tested | Waiting | Review | Done
feature:
goal:                # one sentence: what it achieves and why
autonomy:            # Agent | Guided | Developer
acceptance criteria:  # one per line, with its criterion ID
  - C1:
boundary:            # signature, endpoint, command, screen or file, or a link to its contract
depends on: []       # task numbers
misses: 0            # raised each time PR review sends the task back
test writer:         # who wrote the tests: claude | chatgpt | developer | another tool; may name a model, such as claude/opus
implementer:         # who wrote the code; the same tool as the test writer only in a separate session
acceptance tests:    # filled by the test writer, one path per line
---

## Plan

<!-- Steps, files touched, plan estimate in lines -->

## Questions

<!-- - [blocking] C1 (test-writer | implementer): question
       - Answer (developer): ...
       - Cause: unclear task | missing decision | external dependency | wrong test |
                wrong implementation
     - C1 (test-writer | implementer): question
       - Default (implementer): ... -->

## Evidence

## Notes
