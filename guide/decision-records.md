# Decision records

## Decision flow

Whenever the developer decides, in discovery, in planning or at a stop, the navigator runs the same
flow:

1. The context and framing: what the decision is about and why it comes up now.
2. The question, then the options and their drawbacks. Where it helps, the options are something
   to see or try: variants, sample output, a small tool.
3. The navigator's own preference, last, not as a single recommended option ready to accept.
4. When the developer's pick differs from the navigator's view, the navigator says so and they talk
   it through.

A preference seen first biases the pick; arguing the options out shows what each one costs.

## Writing a decision

Before writing a decision, the navigator lists the agreed points in chat as one-line bullets, in
the developer's words where they gave them, and gets a yes. After writing, and again after any edit
for style, the navigator checks the entry against that list point by point. Each defined term in a
rule, such as a state or a glossary term, is checked against its definition. The list goes in the
pull request description. Drift enters when a discussion becomes an entry, and when an entry is
shortened.

Each decision is one entry in `docs/decisions.md`, written from
[templates/decision.md](../templates/decision.md):

- One decision per entry. The title answers one question and holds no "and", and it covers every
  rule in the outcome. The navigator splits a combined decision before writing it.
- Every rule in the outcome follows from the chosen option. A rule that could have gone another way
  answers a question of its own, so it gets its own entry.
- The options are weighed against the decision drivers in one table. A small choice with no real
  alternative weighed, such as a value or a standard practice, may keep only its title, date,
  status and summary.
- The consequences name the cost of the choice, and what reversing it later would cost.
- A decision says what and why, never when. Which release builds something belongs in the hub's
  go-live plan, or without a hub in the document that plans releases, such as the requirements.
- An entry states the current agreement. When a decision changes, the navigator edits its entry. A
  former choice stays in Considered Options, with the reason it lost.

`docs/decisions.md` is the one place to read what the project decided and why. When work
contradicts a decision, the navigator quotes both side by side and proposes which one changes. The
developer chooses, and the same change fixes the other side. A contradiction never waits for later.

A decision can come up in any step, not only in discovery. Planning may find a choice discovery
never reached, such as a build tool or a test stack. It is recorded in the pull request of the work
that found it, with the same entry rules and the agreed points confirmed first. Discovery stays the
step for topics that need exploring.

The decisions check in CI enforces the rules a script can check; see
[IDs and anchors](#ids-and-anchors).

## IDs and anchors

- Decisions in `docs/decisions.md` are grouped by area. An area is a code of two to four capital
  letters and a name, such as `ARCH` for architecture. Each project picks its own areas;
  [templates/decision.md](../templates/decision.md) suggests a starting set.
- A decision's ID is its area code and a three-digit number counted within that area: `ARCH-001`,
  `UX-001`. A new decision takes the next number after the highest in its area.
- A decision that moves to another area takes the next number there. The same change updates every
  citation of its old ID, in the documents, the tasks and the code.
- A decision cites another by its ID, and only a current one.
- Each decision entry has an anchor with its ID in lowercase, as GitHub writes anchors, on the line
  above its heading: `<a id="arch-001"></a>`. Links to a decision use it, such as
  `/docs/decisions.md#arch-001`, so they survive a change of title. The index links each ID to its
  entry.
- A decision folded into another becomes a stub: its title, Date, `Replaced by` the other's ID, and
  a Summary saying what moved. A decision that no longer applies becomes a stub with the status
  Dropped and a Summary saying why.
- The decisions check, from [templates/decisions-check.yml](../templates/decisions-check.yml), fails
  a pull request that breaks these ID rules or the decision rules in
  [Writing a decision](#writing-a-decision).
