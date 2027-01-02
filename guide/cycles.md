# Cycles

Cycles and their retros are optional. They suit a project with many planned tasks, where a shared
goal and a regular look back pay off. A project that uses them says so in its `AGENTS.md`. Without
cycles, tasks are built in the order of `tasks/order.md`, and the developer can ask for a retro
whenever there is something to learn from. It covers the tasks and pull requests since the last one,
and its pull request holds only the description and the actions.

A [cycle](terms.md#cycle) groups the Ready tasks that should go in together. The retro brings
hindsight while the work is fresh, and lessons reach the next cycle instead of piling up. Planning
can therefore think far ahead: it writes the tasks, and each cycle takes the ones that go in next. A
cycle can take every Ready task.

## Cycle start

The developer and the Project Navigator pick the cycle's tasks and its goal. The goal is one
sentence saying what is true once the cycle's tasks are Done. It is free text: cycles and releases
are independent, and the go-live plan alone says what a release holds.

The pick is a `## Cycle N` section at the top of `tasks/order.md`, with N counted from 1 in each
project. See [Tasks](tasks.md). One cycle runs at a time. Agents start a build role only on a task
in the current cycle. A task that arrives during a cycle joins it or waits for a later cycle; the
developer chooses. A task that joins gets a line under Notes, `Added during cycle N`.

## Cycle end

A cycle ends when its tasks are Done. Carrying an unfinished task over to the next cycle is the
exception: the developer chooses it, and the task file gets a line under Notes,
`Carried over from cycle N`. A task carried over a second time goes back to Planning, to be split or
rethought.

## Retro

Every cycle ends in a retro. The Project Navigator runs it with the developer in one session, and
they fill in the numbers together. It reads the task files of the cycle's tasks and the cycle's
pull requests. The Notes lines `Added during cycle N` and `Carried over from cycle N` give the
tasks added mid-cycle and the tasks carried over.

The retro is the description of the cycle-closing pull request, written from
[templates/retro.md](../templates/retro.md) and labeled `retro`. It keeps the template's headings:
Goal, Dates, Tasks, Numbers, What worked, What didn't, Lessons and Actions. Its Numbers table keeps
these rows, named as written, so every project's retros can be compared:

- Tasks done
- Tasks carried over
- Tasks added mid-cycle
- Misses (by cause)
- Blocking questions (test writer / implementer)
- Question causes
- Judgment calls and actions (expected / unforeseen)
- Review findings fixed before merge

A project may add rows, never rename or remove these.

Every action names its home. An action for the project is a change in the same pull request, such
as a rule in `AGENTS.md`, a fixed decision or a task. A check is code, so it becomes a chore or a
task. The pull request also removes the
`## Cycle N` section from `tasks/order.md`. A carried-over task moves to the top of the tasks not in
a cycle, and the next cycle includes it. An action for the hub becomes an intake issue on the
hub's repository. An action for the workflow becomes a finding on the workflow's repository, posted once
the developer agrees. No retro file stays in the project and the hub keeps no copy: the merged
pull request is the record.

The cycle-closing pull request only closes the cycle. The next cycle starts on its own.
