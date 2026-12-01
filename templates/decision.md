<!-- One entry in docs/decisions.md. The file starts with an index, one row per entry:

     # Decisions

     ## Index

     | No. | Decision | Status | Summary |
     |---|---|---|---|
     | 001 | Statement of the decision | Agreed | We chose X over Y. It gives A. We accept B. |
     | 002 | Question the decision answers? | Open | Weighing X and Y. Waits on <what>. |

     The index may group its rows under topic headings. The entries follow, in number order.
     Section names follow MADR 4.0. -->

## NNN. Statement of the decision

<!-- The title answers one question, with no "and", and says nothing about when it is built. It
     covers every rule in the Decision Outcome. A title that needs "if … if …" or a list holds
     more than one decision.
     While the entry is Open, the title is the question itself, ending in "?". When the decision
     is agreed, the title is rewritten as the statement that answers it. -->

- **Date:**
- **Status:** Agreed            <!-- Open | Agreed | Inferred | Replaced by NNN | Dropped -->
                                <!-- Replaced or Dropped: the entry keeps only its title, Date,
                                     Status and a Summary saying what moved or why it went. -->
                                <!-- Open: not settled yet. The Summary names the options being
                                     weighed and what it waits on: the current discussion, a parked
                                     topic, or the issue where the hub was asked. -->
- **Summary:** We chose X over Y and Z. It gives A. We accept B.

### Context and Problem Statement

<!-- The problem and the forces. Cite other decisions as "decision NNN", only current ones. Name
     any open topic this decision depends on. -->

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
