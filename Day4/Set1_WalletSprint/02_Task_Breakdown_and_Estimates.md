# Task 2: Task Breakdown & Hour Estimates (Three Selected Stories)

## 1. Which Three Stories Were Broken Down (and Why)

We chose the **three P1 core stories** (`WAL-101`, `WAL-102`, `WAL-103` — totaling **13 SP** out of 23 SP) because they directly deliver the Sprint 4 Goal and must be ready for development on Day 1. Breaking stories into tasks between **2 and 6 hours** keeps progress easy to spot during the Daily Stand-up instead of having one giant "Build feature – 20 hrs" card stuck in *In Progress* for days.

---

## 2. Detailed Task Breakdown with Hour Estimates

### Story 1: `WAL-101` — Add Money to Wallet via UPI/Card *(5 SP | Total: 24 hrs)*

| Task ID | Task Description | Layer / Type | Owner | Est. Hours | Initial Board Status |
| --- | --- | --- | --- | --- | --- |
| `WAL-101-T1` | Finalize API contract & request/response DTOs (`POST /api/v1/wallet/topup`) | Design / API | Aarav | 3 hrs | To Do |
| `WAL-101-T2` | Create DB migration for `wallet_transactions` table and `idempotency_key` unique index | Database | Aarav | 3 hrs | To Do |
| `WAL-101-T3` | Implement Spring Boot top-up service with mock UPI/card gateway adapter | Backend | Aarav | 6 hrs | To Do |
| `WAL-101-T4` | Build React top-up screen with amount validation, spinner, and error banner | Frontend | Rohan | 5 hrs | To Do |
| `WAL-101-T5` | Write JUnit/Mockito unit & integration tests (valid, zero/negative, duplicate key) | Testing | Karthik | 4 hrs | To Do |
| `WAL-101-T6` | Peer code review, fix review comments, verify DoD checklist | Review / QA | Divya | 3 hrs | To Do |

**Story subtotal:** `3 + 3 + 6 + 5 + 4 + 3 = 24 hrs` (~4.8 hrs/SP)

---

### Story 2: `WAL-102` — View Recent Wallet Transaction History with Filters *(3 SP | Total: 16 hrs)*

| Task ID | Task Description | Layer / Type | Owner | Est. Hours | Initial Board Status |
| --- | --- | --- | --- | --- | --- |
| `WAL-102-T1` | Build paginated `GET /api/v1/wallet/transactions` endpoint (date range & type filters) | Backend | Divya | 4 hrs | To Do |
| `WAL-102-T2` | Add composite index `(wallet_id, created_at DESC)` and check query plan | Database | Divya | 2 hrs | To Do |
| `WAL-102-T3` | Build React transaction table, filter dropdowns, pagination, and empty state | Frontend | Rohan | 5 hrs | To Do |
| `WAL-102-T4` | Write API & UI tests (empty wallet, page boundary, credit/debit filter) | Testing | Karthik | 3 hrs | To Do |
| `WAL-102-T5` | Peer code review, UI spacing check on mobile viewport, merge | Review / QA | Aarav | 2 hrs | To Do |

**Story subtotal:** `4 + 2 + 5 + 3 + 2 = 16 hrs` (~5.3 hrs/SP)

---

### Story 3: `WAL-103` — Peer-to-Peer (P2P) Wallet Transfer via Mobile Number *(5 SP | Total: 24 hrs)*

| Task ID | Task Description | Layer / Type | Owner | Est. Hours | Initial Board Status |
| --- | --- | --- | --- | --- | --- |
| `WAL-103-T1` | Implement recipient lookup endpoint (`GET /api/v1/users/lookup?mobile=...`) | Backend | Sneha | 3 hrs | To Do |
| `WAL-103-T2` | Add transfer validation rules (insufficient funds, self-transfer block, ₹10k daily limit) | Backend | Sneha | 4 hrs | To Do |
| `WAL-103-T3` | Implement atomic debit/credit logic (`@Transactional` + optimistic locking `@Version`) | Backend / DB | Sneha | 5 hrs | To Do |
| `WAL-103-T4` | Build React P2P transfer form, confirmation modal, and success receipt card | Frontend | Rohan | 5 hrs | To Do |
| `WAL-103-T5` | Write concurrency & negative-case tests (double click, race condition, wrong number) | Testing | Karthik | 4 hrs | To Do |
| `WAL-103-T6` | Peer review, API documentation update, merge to `develop` | Review / Docs | Divya | 3 hrs | To Do |

**Story subtotal:** `3 + 4 + 5 + 5 + 4 + 3 = 24 hrs` (~4.8 hrs/SP)

---

## 3. Summary Check Against Team Capacity

| Story | Points (SP) | Total Est. Hours | Hours per SP |
| --- | --- | --- | --- |
| `WAL-101` | 5 | 24 hrs | 4.8 hrs/SP |
| `WAL-102` | 3 | 16 hrs | 5.3 hrs/SP |
| `WAL-103` | 5 | 24 hrs | 4.8 hrs/SP |
| **Subtotal (3 core stories)** | **13 SP** | **64 hrs** | **4.9 hrs/SP** |

**Sanity check:** The remaining **10 SP** (`WAL-104` 3 SP, `WAL-105` 5 SP, `WAL-106` 2 SP) would roughly need ~50–55 hrs at the same rate, bringing total sprint task effort to **~115–120 dev/QA hours**. With 5 developers over 10 days (even using a realistic ~5–5.5 focused hrs/day = `250–275 hrs`), we are NOT overloaded on paper—wait, why is task sum lower than raw hours? Because:
- Story tasks only estimate direct implementation/testing, not daily stand-ups, debugging surprises, environment issues, PR discussions, refinement for Sprint 5, or mid-sprint changes.
- Notice on Rohan's side: he owns all 3 frontend tasks (`5 + 5 + 5 = 15 hrs`), which is very comfortable for 10 days, so he can also help Karthik with UI tests or pick up `WAL-106` frontend.

---

## 4. Sprint Board Snapshot (Initial Layout — Day 1 Morning)

| To Do | In Progress | In Review / QA | Done |
| --- | --- | --- | --- |
| `WAL-101-T1` to `T6` (24h)<br>`WAL-102-T1` to `T5` (16h)<br>`WAL-103-T1` to `T6` (24h)<br>*(plus `WAL-104`, `WAL-105`, `WAL-106`)* | *(empty at kickoff)* | *(empty at kickoff)* | *(empty at kickoff)* |

---

## 5. Design Decisions Worth Explaining

1. **Idempotency key on `WAL-101` (`T2`):** In fintech apps, a double-tap or network retry must never credit the wallet twice. Adding a unique constraint early saves rework later.
2. **Optimistic locking on `WAL-103` (`T3`):** Using `@Version` prevents lost updates when two transfers hit the same wallet within milliseconds.
3. **Separate QA task per story:** Writing tests as explicit subtasks guarantees testing isn't squeezed out on Day 10.

