<!-- One entry in docs/decisions.md. The file starts with an index, one row per entry:

     # Decisions

     ## Index

     ### ARCH: Architecture

     | ID | Decision | Status | Summary |
     |---|---|---|---|
     | [ARCH-001](#arch-001) | Statement of the decision | Agreed | We chose X over Y. It gives A. We accept B. |
     | [ARCH-002](#arch-002) | Question the decision answers? | Open | Weighing X and Y. Waits on <what>. |

     ### UX: User experience

     | ID | Decision | Status | Summary |
     |---|---|---|---|
     | [UX-001](#ux-001) | Statement of the decision | Agreed | We chose X over Y. It gives A. We accept B. |

     Each area heading gives the area's code and name, and holds the rows of that area's decisions.
     Suggested areas, to keep, rename, drop or add to as the project needs:
     ARCH architecture, UX user experience, OPS operations and hosting, DATA data and storage,
     SEC security, API external interfaces, TEST testing and quality.
     Each ID in the index links to its entry.
     The entries follow, grouped by area in the index's order, each area in number order.
     Each entry has an anchor with its ID in lowercase on the line above its heading, so links to
     it survive a title change. Other documents link to it from the repository root:
     [ARCH-001](/docs/decisions.md#arch-001).
     Section names follow MADR 4.0. -->

<a id="area-nnn"></a>
## AREA-NNN. Statement of the decision

<!-- The title answers one question, with no "and", and says nothing about when it is built. It
     covers every rule in the Decision Outcome. A title that needs "if … if …" or a list holds
     more than one decision.
     While the entry is Open, the title is the question itself, ending in "?". When the decision
     is agreed, the title is rewritten as the statement that answers it. -->

- **Date:**
- **Status:** Agreed            <!-- Open | Agreed | Inferred | Replaced by AREA-NNN | Dropped -->
                                <!-- Replaced or Dropped: the entry keeps only its title, Date,
                                     Status and a Summary saying what moved or why it went. -->
                                <!-- Open: not settled yet. The Summary names the options being
                                     weighed and what it waits on: the current discussion, a parked
                                     topic, the issue where the hub was asked, or where the work
                                     is expected to settle it. -->
                                <!-- Inferred: assumed where nothing settles it yet. The Summary
                                     names what would confirm or replace it: the industry's
                                     common practice, the hub, or a measurement. -->
- **Summary:** We chose X over Y and Z. It gives A. We accept B.

<!-- A small choice with no real alternative weighed, such as a value or a standard practice, may
     end here, after its Summary. The sections below are for choices with real trade-offs. -->

### Context and Problem Statement

<!-- The problem and the forces. Cite other decisions by ID, such as ARCH-001, only current
     ones. Name any open topic this decision depends on. -->

### Decision Drivers

- <!-- criterion -->

### Considered Options

| Option | <driver 1> | <driver 2> |
|---|---|---|
| **X (chosen)** | | |
| Y | | |

<!-- Every cell is filled. An Open decision marks a cell not yet known with "?". When the chosen
     option changes, the former choice stays here and the outcome says why it lost. -->

### Decision Outcome

Chosen option: X, because <which drivers decided it and why the other options lost>.

<!-- The rules the choice sets. Each one follows from the chosen option; a rule that could have
     gone another way is a decision of its own, in its own entry. A rule that forbids something
     also names what to use instead.
     An Open decision leaves this section empty. -->

#### Consequences

- Good, because …
- Bad, because …
- Reversal: <!-- what changing this decision later would cost -->

#### Confirmation

<!-- Optional. How the decision is checked to hold: a build rule, a test, a review. -->

### More Information

<!-- Optional. Sources: the documentation, articles and code the decision relied on, as links. -->
