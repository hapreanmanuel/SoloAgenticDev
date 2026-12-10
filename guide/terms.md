# Terms

- **Navigator:** The role that works with the developer. It is a role, not a session; it runs in
  the main session. The developer decides the direction; the navigator asks, proposes and records.
- **Hub Navigator:** One per hub. Runs framing, proposes handoffs, answers the projects' `question`
  issues, and never reads a project's files.
- **Project Navigator:** One per project repository, so a product can have several. Runs
  discovery, planning and chores, and asks the hub through `question` issues or a note for the
  developer. It starts the build roles and reads what they report on the pull request (stops and
  the pull request itself); it takes no build role itself.
- **Product:** What the developer builds and offers, made of one or more projects.
- **Hub:** The developer's home for a product: everything outside its projects' scope. See
  [Hub](hub.md).
- **Framing:** The hub's step: which projects the product needs and which one owns new work. See
  [Framing](hub.md#framing).
- **Ambition:** Why the developer builds the product. It lives in the hub.
- **Goal:** A result the product should reach, measurable where it can be. It lives in the hub.
- **Non-goal:** Something the product deliberately doesn't do or pursue. It lives in the hub.
- **Project:** One codebase that makes sense on its own and runs through the loop.
- **Objective:** What one project achieves for its users, in its own terms, with no hub reason.
- **Handoff:** An issue the hub opens on a project's repository to pass it work. See
  [Handoffs](hub.md#handoffs).
- **Feature:** A capability the project gains, described in the project documents and split into
  tasks.
- **Task:** One piece of a feature that can be built and checked on its own, recorded in one task
  file. A code task ends in one pull request.
- **Chore:** A change that adds no behavior at a boundary, made without a task file. See
  [Chores](tasks.md#chores).
- **Cycle:** A group of Ready tasks built together toward one goal, ended by a retro. See
  [Cycles](cycles.md).
- **Boundary:** Where a task's behavior is seen from outside: a signature, an endpoint, a command, a
  screen or a file. The task names it before any test is written.
- **Acceptance criteria:** Checkable statements that prove a task works. Each has a fixed ID within
  its task, `C1`, `C2` and so on, which tests and questions name.
- **Plan estimate:** The number of lines the plan expects to change. If the change grows past twice
  the estimate, work stops and the task goes to Waiting, so the developer can split it or accept the
  new size.
- **Stop:** A point where a task needs something only the developer can give: an answer, a pick or
  an action. The task waits until it gets it. See [Stops](build.md#stops).
- **Blocking question:** An open point where a wrong guess would be costly or hard to undo, such as
  something irreversible, a contract, the data model, scope, spending, security or privacy. A choice
  PR review can still change cheaply, such as a name in the documents' terms, isn't costly: it gets
  a stated default. A blocking question stops the task until the developer answers.
- **Judgment call:** An open point that rests on the developer's judgment rather than a check, such
  as look and feel, tuning or a choice between valid options, and that can't be decided until part
  of the task is built. One that can be decided earlier is settled in planning and becomes a
  criterion. One that is foreseen but needs something built first is an expected stop.
- **Stated default:** An agent's choice on an open point that needs no stop, written in the task
  with its reason. A judgment call the task doesn't name gets one, in a `[judgment]` entry. The
  developer can overrule it at PR review.
- **Test approval:** The implementer's check of the acceptance tests against its plan and the
  criteria, before it writes code. See [Build roles](build.md#build-roles).
- **PR review:** The developer's check of a pull request before merging it: what no check covers.
  See [Definition of Done](tasks.md#definition-of-done).
- **Decision status:** One of five.
  - **Open:** Not settled yet; its title is the question, and it names what it waits on or where
    it is expected to be taken.
  - **Inferred:** Assumed where nothing settles it yet, as a team in the industry would or as a
    first value until data exists; it names what would confirm or replace it.
  - **Agreed:** Settled with the developer.
  - **Replaced:** Folded into the decision it points to.
  - **Dropped:** No longer applies.
- **Check:** A test, build step or CI job that passes or fails without anyone's judgment.
- **Evidence:** Output that shows an acceptance criterion holds where no check can: a log, a
  screenshot, a command's output. It names the command or steps that produced it and the revision
  they ran on.
- **Acceptance test:** A test the test writer derives from an acceptance criterion before any code
  exists. The implementer approves it before writing code, makes it pass and never changes it. Only
  a test writer commit changes it.
- **Spike:** Throwaway code that proves an idea or answers a question. It is deleted once its lesson
  is recorded. In a project, a spike is a task; in a hub, it stays in the hub.
