# Task 1: Sprint Planning, Average Velocity & Sprint Goal

## 1. Team Snapshot (Simulated Roster)

- **Developers (5):** Aarav Kulkarni (Backend), Divya Menon (Backend/Security), Rohan Deshmukh (Frontend), Sneha Iyer (Payments Integration), Karthik Nair (QA Automation & Backend)
- **Product Owner:** Meera Rao
- **Scrum Master:** Vikram Joshi
- **Sprint:** Sprint 4 — **10 working days** (Days 1–10)
- **Product:** **PayNest** — Digital Wallet Application

---

## 2. Average Velocity Calculation

Formula:

$$\text{Average Velocity} = \frac{\text{Sprint 1} + \text{Sprint 2} + \text{Sprint 3}}{3}$$

Calculation using the official values from the assignment:

- Sprint 1 = **21 SP**
- Sprint 2 = **24 SP**
- Sprint 3 = **23 SP**
- Sum = `21 + 24 + 23 = 68 SP`
- Average = `68 ÷ 3 = 22.67 SP`

### Why we commit to **23 story points** (and not 24)
- Standard rounding puts `22.67` at **23 SP**.
- Our historical range is `21–24 SP`, so 23 SP sits right inside what the team has already proven it can deliver.
- Jumping to 24 SP would match our best-ever sprint with zero buffer for defects or clarifications; stopping at 22 SP would unnecessarily leave out small valuable work when our backlog naturally totals 23 SP.

---

## 3. Product Backlog & Sprint 4 Selection *(Simulated Backlog)*

| ID | User Story | Priority | Points (SP) | Selected for Sprint 4? | Reason for Selection / Deferral |
| --- | --- | --- | --- | --- | --- |
| `WAL-101` | Add money to wallet via UPI/card (mock gateway) | High (P1) | 5 | **Yes** | Core funding flow; needed before transfers can be tested end-to-end. |
| `WAL-102` | View recent wallet transaction history with filters | High (P1) | 3 | **Yes** | Users need visibility right after adding or sending money. |
| `WAL-103` | Peer-to-peer (P2P) wallet transfer using mobile number | High (P1) | 5 | **Yes** | Primary value story for Sprint 4; depends on balance/ledger structure from `WAL-101`. |
| `WAL-104` | Low-balance wallet alert (in-app + email) | Medium (P2) | 3 | **Yes** | Lightweight notification story that rounds out core wallet usability. |
| `WAL-105` | Download monthly wallet statement as PDF | Medium (P2) | 5 | **Yes** | Useful reporting feature, though lowest urgency among the 5-point items. |
| `WAL-106` | Save favourite beneficiary contacts | Low (P3) | 2 | **Yes** | Small convenience story that pairs neatly with `WAL-103` and matches our 23 SP target. |
| `WAL-107` | Multi-currency balance display | Low (P3) | 8 | No | Large story; exceeds remaining velocity and not required for MVP release. |
| `WAL-108` | Split bill request between friends | Low (P3) | 5 | No | Depends on `WAL-103` being live and stable first. |
| `WAL-109` | Dark mode UI theme for wallet dashboard | Low (P3) | 2 | No | Nice-to-have cosmetic change; lower priority than `WAL-106`. |
| `WAL-110` | Biometric login fallback setting | Medium (P2) | 5 | No | Not yet refined — security team still reviewing device-keystore rules. |

### Selected Sprint Backlog Total

`5 (WAL-101) + 3 (WAL-102) + 5 (WAL-103) + 3 (WAL-104) + 5 (WAL-105) + 2 (WAL-106) = 23 SP`

This matches the rounded average velocity (**23 SP**) exactly.

---

## 4. Measurable Sprint Goal

> **Sprint 4 Goal:** Enable PayNest users to **fund their wallet, transfer money to another wallet user via mobile number, and review/filter recent transactions**—measured by completing all core money-movement flows (`WAL-101`, `WAL-102`, `WAL-103`) with **100% of acceptance criteria passing**, **zero high-severity defects** in QA, and **at least 90% of committed P1 test cases automated** before the Day 10 Sprint Review.

### Why this goal works
- **Focused on outcome, not a ticket list:** It states what users can actually *do* by the end of Day 10.
- **Measurable:** Clear targets (`100% AC passing`, `0 high-severity bugs`, `≥90% P1 automated tests`).
- **Flexible on lower-priority scope:** Notice `WAL-105` (PDF statement) and `WAL-106` (favourites) are helpful extras—if a high-priority business change hits mid-sprint (which happens on Day 4!), the team knows what protects the goal.

---

## 5. Quick Planning Notes (How the Team Reached This)

During Sprint Planning, the PO initially asked whether we could pull `WAL-108` (Split bill, 5 SP) as well. Aarav and Sneha flagged that `WAL-103` (P2P transfer) hadn't been built yet, so estimating split-bill dependencies inside the same sprint would add hidden risk and push us to 28 SP—well past our 24 SP high. The team kept `WAL-108` in the Product Backlog for Sprint 5.
