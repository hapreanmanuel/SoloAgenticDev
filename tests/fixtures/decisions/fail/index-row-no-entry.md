<!-- expect: Index row UX-003 has no entry -->
# Decisions

<!-- A comment that mentions ARCH-999 and has "and" in it is ignored. -->

## Index

### ARCH: Architecture

| ID | Decision | Status | Summary |
|---|---|---|---|
| [ARCH-001](#arch-001) | One service per bounded context | Agreed | We chose services over a monolith. It gives isolation. We accept more deploys. |
| [ARCH-002](#arch-002) | Which queue carries events? | Open | Weighing Kafka and SQS. Waits on the load test. |
| [ARCH-003](#arch-003) | Postgres as the store | Replaced by ARCH-004 | Moved to ARCH-004. |
| [ARCH-004](#arch-004) | Postgres with read replicas | Agreed | We chose replicas over one node. It gives read scale. We accept lag. |

### UX: User experience

| ID | Decision | Status | Summary |
|---|---|---|---|
| [UX-001](#ux-001) | Dark mode follows the system | Inferred | Common practice; a user study would confirm it. |
| [UX-002](#ux-002) | Custom fonts | Dropped | No longer needed. |
| [UX-003](#ux-003) | Ghost | Agreed | Nothing. |

<a id="arch-001"></a>
## ARCH-001. One service per bounded context

- **Date:** 2026-11-01
- **Status:** Agreed
- **Summary:** We chose services over a monolith. It gives isolation. We accept more deploys.

### Context and Problem Statement

Builds on ARCH-004, a current decision.

### Considered Options

| Option | Isolation | Cost |
|---|---|---|
| **Services (chosen)** | High | More deploys |
| Monolith | Low | One deploy |

<a id="arch-002"></a>
## ARCH-002. Which queue carries events?

- **Date:** 2026-11-02
- **Status:** Open
- **Summary:** Weighing Kafka and SQS. Waits on the load test.

### Considered Options

| Option | Throughput | Cost |
|---|---|---|
| Kafka | High | ? |
| SQS | ? | Low |

<a id="arch-003"></a>
## ARCH-003. Postgres as the store

- **Date:** 2026-11-03
- **Status:** Replaced by ARCH-004
- **Summary:** Moved to ARCH-004.

<a id="arch-004"></a>
## ARCH-004. Postgres with read replicas

- **Date:** 2026-11-04
- **Status:** Agreed
- **Summary:** We chose replicas over one node. It gives read scale. We accept lag.

<a id="ux-001"></a>
## UX-001. Dark mode follows the system

- **Date:** 2026-11-05
- **Status:** Inferred
- **Summary:** Common practice; a user study would confirm it.

<a id="ux-002"></a>
## UX-002. Custom fonts

- **Date:** 2026-11-06
- **Status:** Dropped
- **Summary:** No longer needed.
