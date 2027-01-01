# Terms

- <a id="navigator"></a>**Navigator:** The role that works with the developer. It is a role, not a
  session; it runs in the main session. The developer decides the direction; the navigator asks,
  proposes and records. The navigator keeps the overview of the project and maintains its documents,
  architecture and tasks. It reads code to answer the developer's questions and to guide their
  review, but separate agents write the code, make the [chores](tasks.md#chores) and do the
  [reviews](tasks.md#separate-review).
- <a id="hub-navigator"></a>**Hub Navigator:** One per hub. Runs framing, proposes handoffs, answers
  the projects' `question` issues, triages intake, and keeps the overview across the projects.
- <a id="project-navigator"></a>**Project Navigator:** One per project repository, so a product can
  have several. Runs discovery and planning, and asks the hub through `question` issues or intake
  issues. It starts the agents for build roles, chores and separate reviews, and reads what they
  report on the pull request.
- <a id="product"></a>**Product:** What the developer builds and offers, made of one or more
  projects.
- <a id="hub"></a>**Hub:** The developer's home for a product: everything outside its projects'
  scope. See [Hub](hub.md).
- <a id="framing"></a>**Framing:** The hub's step: which projects the product needs and which one
  owns new work. See [Framing](hub.md#framing).
- <a id="ambition"></a>**Ambition:** Why the developer builds the product. It lives in the hub.
- <a id="goal"></a>**Goal:** A result the product should reach, measurable where it can be. It lives
  in the hub.
- <a id="non-goal"></a>**Non-goal:** Something the product deliberately doesn't do or pursue. It
  lives in the hub.
- <a id="project"></a>**Project:** One codebase that makes sense on its own and that a separate team
  or organization would run in the industry. It runs through the loop.
- <a id="objective"></a>**Objective:** What one project achieves for its users, in its own terms,
  with no hub reason.
- <a id="handoff"></a>**Handoff:** An issue the hub opens on a project's repository to pass it work.
  See [Handoffs](hub.md#handoffs).
- <a id="intake"></a>**Intake:** An issue a project opens on the hub's repository to send it what the
  project doesn't own. See [Intake](hub.md#intake).
- <a id="feature"></a>**Feature:** A capability the project gains, described in the project
  documents and split into tasks.
- <a id="task"></a>**Task:** One piece of a feature that can be built and checked on its own,
  recorded in one task file or one [issue](tasks.md#work-in-an-issue). A code task ends in one pull
  request.
- <a id="chore"></a>**Chore:** A change that adds no behavior at a boundary, made without a task
  file. See [Chores](tasks.md#chores).
- <a id="cycle"></a>**Cycle:** A group of Ready tasks built together toward one goal, ended by a
  retro. Optional. See [Cycles](cycles.md).
- <a id="risk-level"></a>**Risk level:** How costly a mistake in a task would be: high, normal or
  feel. It decides how the task is tested and reviewed. See [Risk](tasks.md#risk).
- <a id="boundary"></a>**Boundary:** Where a task's behavior is seen from outside: a signature, an
  endpoint, a command, a screen or a file. The task names it before any test is written.
- <a id="acceptance-criteria"></a>**Acceptance criteria:** Checkable statements that prove a task
  works. Each has a fixed ID within its task, `C1`, `C2` and so on, which tests and questions name.
- <a id="plan-estimate"></a>**Plan estimate:** The number of lines the plan expects to change. See
  [Stops](build.md#stops).
- <a id="stop"></a>**Stop:** A point where a task needs something only the developer can give: an
  answer, a pick or an action. The task waits until it gets it. See [Stops](build.md#stops).
- <a id="blocking-question"></a>**Blocking question:** An open point where a wrong guess would be
  costly or hard to undo, such as something irreversible, a contract, the data model, scope,
  spending, security or privacy. A choice PR review can still change cheaply, such as a name in the
  documents' terms, isn't costly: it gets a stated default. A blocking question stops the task until
  the developer answers.
- <a id="judgment-call"></a>**Judgment call:** An open point that rests on the developer's judgment
  rather than a check, such as look and feel, tuning or a choice between valid options, and that
  can't be decided until part of the task is built. See [Stops](build.md#stops).
- <a id="stated-default"></a>**Stated default:** An agent's choice on an open point that needs no
  stop, written in the task with its reason. The developer can overrule it at PR review.
- <a id="test-approval"></a>**Test approval:** The implementer's check of the acceptance tests
  against its plan and the criteria, before it writes code. See [Build roles](build.md#build-roles).
- <a id="separate-review"></a>**Separate review:** A review of a finished change by a fresh agent,
  the reviewer, before the developer's PR review. See [Separate review](tasks.md#separate-review).
- <a id="signature"></a>**Signature:** The line that ends a plan, a review or a pull request and
  says who did the work. See [Signature](collaboration.md#signature).
- <a id="pr-review"></a>**PR review:** The developer's check of a pull request before merging it:
  what no check covers. See [Definition of Done](tasks.md#definition-of-done).
- <a id="decision-status"></a>**Decision status:** One of five.
  - **Open:** Not settled yet; its title is the question, and it names what it waits on or where
    it is expected to be taken.
  - **Inferred:** Assumed where nothing settles it yet, as a team in the industry would or as a
    first value until data exists; it names what would confirm or replace it.
  - **Agreed:** Settled with the developer.
  - **Replaced:** Folded into the decision it points to.
  - **Dropped:** No longer applies.
- <a id="check"></a>**Check:** A test, build step or CI job that passes or fails without anyone's
  judgment.
- <a id="evidence"></a>**Evidence:** Output that shows an acceptance criterion holds where no check
  can: a log, a screenshot, a command's output. It names the command or steps that produced it and
  the revision they ran on.
- <a id="acceptance-test"></a>**Acceptance test:** A test the test writer derives from an acceptance
  criterion before any code exists. See [Build roles](build.md#build-roles).
- <a id="spike"></a>**Spike:** Throwaway code that proves an idea or answers a question. It is
  deleted once its lesson is recorded. In a project, a spike is a task; in a hub, it stays in the
  hub.
