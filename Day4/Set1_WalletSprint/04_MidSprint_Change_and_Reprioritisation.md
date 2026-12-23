# Task 4: Mid-Sprint Refund-to-Wallet Request & Backlog Reprioritisation
## 1. What Happened on Day 4

At midday on Day 4, the Head of Operations emails the Product Owner (Meera Rao): a pilot merchant partner reported that failed/cancelled orders currently take **5–7 business days** to refund back to bank cards, causing support tickets to pile up. They want **instant refund-to-wallet** (`WAL-111`) inside Sprint 4.

The team held a quick **20-minute emergency refinement** to size the request and check what can realistically fit in the remaining 6 working days (Days 5–10).

### Quick Sizing of the New Request
- **`WAL-111` — Instant refund-to-wallet for failed/cancelled merchant orders**
  - **Acceptance Criteria (minimum viable scope):**
    - Credit user wallet atomically with the refund amount when a verified failed/cancelled order webhook arrives.
    - Store `REFUND` entry in `wallet_transactions` linked to original `order_id` (idempotent so duplicate webhooks never double-refund).
    - Display refund row clearly inside Transaction History (`WAL-102`).
  - **Estimate:** **5 SP** *(reuses the `wallet_transactions` ledger from `WAL-101` and list UI from `WAL-102`, which keeps it at 5 SP instead of 8 SP).*

---

## 2. Why We Cannot Simply "Add" It

- Original committed scope: **23 SP**
- If we just squeezed in `WAL-111`: `23 + 5 = 28 SP`
- Team's average velocity: **22.67 SP** (best sprint ever: **24 SP**)
- Pushing to **28 SP** would be **~23.5% above average velocity** with only 6 days remaining. In practice, that almost always leads to skipped tests, rushed code reviews, half-finished stories, and spillover into Sprint 5.

So our rule stays: **something of equal size must leave the sprint** if the business confirms `WAL-111` is more urgent right now.

---

## 3. Reprioritisation Decision (What Is Added, What Is Removed)

| Action | Story ID & Title | Story Points | Reason |
| --- | --- | --- | --- |
| **ADDED** | `WAL-111` — Instant refund-to-wallet for failed/cancelled merchant orders | **+5 SP** | Direct business impact (cuts support tickets & refund wait from 5–7 days to seconds); reuses ledger & history UI already being built. |
| **REMOVED** | `WAL-105` — Download monthly wallet statement as PDF | **-5 SP** | Same effort (5 SP), **zero code merged yet** (only a 20-minute look at a PDF library on Day 3), and not part of core money-movement Sprint Goal. Returned to **top of Product Backlog** for Sprint 5. |
| **UNCHANGED** | `WAL-101` (5), `WAL-102` (3), `WAL-103` (5), `WAL-104` (3), `WAL-106` (2) | **18 SP** | `WAL-106` is already Done; `WAL-101`–`WAL-103` are mid-build and directly required for the Sprint Goal (and `WAL-101`/`102` actually enable `WAL-111`!). |

### Sprint 4 Scope Check After Swap
- Before Day 4: `23 SP`
- After swap: `23 - 5 + 5 = 23 SP` *(net scope change = **0 SP**)*

### Why we did NOT swap out `WAL-104` (3 SP) + `WAL-106` (2 SP)
`WAL-106` (2 SP) was **already completed on Day 2**, so removing it makes no sense. `WAL-105` (5 SP) is a clean 1-for-1 swap with negligible sunk cost.

---

## 4. Updated Backlog Order (Sprint 4 vs. Sprint 5)

**Remaining Sprint 4 Active Scope (23 SP total):**
1. `WAL-106` — Save favourite beneficiaries *(2 SP — Done Day 2)*
2. `WAL-102` — Transaction history with filters *(3 SP — Done Day 4)*
3. `WAL-101` — Add money to wallet *(5 SP — In Progress)*
4. `WAL-103` — P2P wallet transfer *(5 SP — In Progress)*
5. `WAL-104` — Low-balance alerts *(3 SP — To Do)*
6. `WAL-111` — Instant refund-to-wallet *(5 SP — **Added Day 4**, starts after `WAL-101` ledger merges)*

**Top of Product Backlog (Deferred to Sprint 5):**
1. `WAL-105` — Download monthly wallet statement as PDF *(5 SP — returned at **Priority #1**)*
2. `WAL-108` — Split bill request between friends *(5 SP)*
3. `WAL-110` — Biometric login fallback *(5 SP — pending security review)*
4. `WAL-107` — Multi-currency balance display *(8 SP)*
5. `WAL-109` — Dark mode UI theme *(2 SP)*

---

## 5. Who Decides What? (Scrum Roles & Boundaries)

| Role | Name | Responsibility in This Mid-Sprint Change |
| --- | --- | --- |
| **Business / Stakeholders** | Head of Operations | Raises the urgent request and explains business urgency (support tickets, partner SLA). **Cannot** assign tasks directly to developers. |
| **Product Owner** | Meera Rao | **Owns the final priority decision:** confirms `WAL-111` delivers more immediate value than `WAL-105`, approves moving `WAL-105` to Sprint 5, and writes clear acceptance criteria for `WAL-111`. |
| **Developers** | Aarav, Divya, Rohan, Sneha, Karthik | **Own the estimate & feasibility:** size `WAL-111` at 5 SP, confirm `WAL-105` has no heavy sunk cost, and flag any technical dependency (must follow `WAL-101` ledger schema). |
| **Scrum Master** | Vikram Joshi | **Facilitates & protects the team:** stops silent scope creep, ensures it's a transparent swap (not "add 5 SP free"), updates sprint change logs, and confirms stakeholders understand the trade-off. |

### Does the Sprint Goal stay valid?
**Yes.** The core goal—funding wallets, P2P transfers, and transaction visibility with zero high-severity bugs—still stands. We only add a brief note inside the Sprint Goal log: *"`WAL-111` (refund-to-wallet) swapped in for `WAL-105` (PDF statement) by PO decision on Day 4; overall Sprint Goal remains valid."* (In Scrum, the sprint is only cancelled when the Sprint Goal becomes completely obsolete—which is not the case here.)



