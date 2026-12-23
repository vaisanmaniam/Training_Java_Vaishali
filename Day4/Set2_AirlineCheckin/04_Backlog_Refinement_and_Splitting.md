# Task 4: Backlog Refinement — Top 5 Stories, Vertical Splitting & Re-Estimation
## 1. Refinement Session Details

- **Meeting:** Sprint 6 Backlog Refinement (held on Sprint 5, Day 5 during IST/GMT overlap window: **03:00 PM IST / 09:30 AM GMT**)
- **Duration:** 60 minutes
- **Attendees:** Ritu Kapoor (PO), Arjun Mehta (SM), Priya, Nikhil, Ananya, Siddharth, Oliver, Hannah
- **Goal:** Ensure next sprint's top 5 stories are **clear, small enough to finish inside an 8-day sprint (`≤ 8 SP`), and estimated** using Planning Poker (modified Fibonacci: `1, 2, 3, 5, 8, 13`).

---

## 2. Top 5 Candidate Stories Before Refinement

| Rank | Story ID | User Story | Initial Estimate | Refinement Flag |
| --- | --- | --- | --- | --- |
| 1 | `AIR-301` | **Self-service flight rebooking & fare difference calculation** | **13 SP** | **OVERSIZED — must split!** Exceeds 8 SP limit and bundles search, pricing, and ticket reissue. |
| 2 | `AIR-302` | Multi-passenger group check-in (up to 6 passengers on one PNR) | 8 SP | Ready — tight edge cases (mixed seat availability) noted in AC. |
| 3 | `AIR-303` | Special assistance request (wheelchair & meal preference) | 5 SP | Ready — static dropdowns + PNR SSR code writeback confirmed. |
| 4 | `AIR-304` | Passport/visa expiry validation for international routes | 5 SP | Ready — PO confirmed rule: passport must have ≥6 months validity from travel date. |
| 5 | `AIR-305` | Export digital boarding pass to Apple/Google Wallet | 3 SP | Ready — uses existing QR payload from `AIR-205`. |

**Before splitting total:** `13 + 8 + 5 + 5 + 3 = 34 SP` *(and `AIR-301` alone is over 40% of an entire sprint!)*

---

## 3. Why `AIR-301` (13 SP) Was Split **Vertically** (Not Horizontally)

- **Bad split (horizontal layers):** *"Build DB tables (3 SP)"*, *"Build backend APIs (5 SP)"*, *"Build React UI (5 SP)"*. None of those delivers usable passenger value if Sprint 6 runs out of time on Day 8.
- **Good split (vertical slices — SPIDR / workflow steps):** Each slice cuts through UI + API + DB + tests and delivers a **working, demoable piece** of the rebooking flow.

### Vertical Split & Planning Poker Re-Estimation

| New Story ID | Vertical Slice | Independent Value Delivered | Planning Poker Re-Estimate |
| --- | --- | --- | --- |
| **`AIR-301a`** | **Search eligible alternate flights** (same route, next 48 hours, seat availability check) | Passenger can immediately see what alternate flights exist without calling the call center. | **3 SP** |
| **`AIR-301b`** | **Calculate & display fare difference summary** (base fare diff + tax + reschedule fee breakdown) | Passenger sees exact transparent cost before deciding to change flights. | **3 SP** |
| **`AIR-301c`** | **Confirm flight swap & reissue updated itinerary** (update PNR, invalidate old boarding pass, email new confirmation) | Completes end-to-end self-service rebooking and frees up support agents. | **5 SP** |

*(Note on payment edge case: if fare difference `> 0`, `AIR-301c` reuses the existing payment adapter from `AIR-203` once PayWing sandbox is live! For zero-cost changes—e.g. airline-initiated delay waivers—it already works standalone.)*

### Re-Estimation Check: Why `11 SP` instead of `13 SP`?
- **Original single story:** `13 SP` (bundled high uncertainty — team padded for combining search filtering, tax rules, and reissue edge cases inside one ticket).
- **Split total:** `3 + 3 + 5 = 11 SP` (`2 SP` lower!).
- **Team rationale during Planning Poker:** When `AIR-301` was broken apart, Nikhil and Priya realized the airline's internal `/fares/quote` API already returns tax breakdowns—so `AIR-301b` dropped from a feared 5 SP down to **3 SP**. Splitting removed hidden guesswork. *(Note: sometimes splitting increases total points slightly because of extra deployment/QA overhead, so we always re-estimate each slice fresh instead of mechanically dividing `13 ÷ 3`.)*

---

## 4. Team Discussion Snippet (Refinement Highlights)

- **Ananya (Frontend):** *"If we keep `AIR-301` at 13 points, Siddharth won't get anything testable until Day 6 or 7."*
- **Ritu (PO):** *"I'd rather release flight search (`AIR-301a`) and fare summary (`AIR-301b`) cleanly even if reissuing carries a payment dependency."*
- **Siddharth (QA):** *"Splitting also lets me verify fare rounding edge cases on `AIR-301b` independently from email reissue on `AIR-301c`."*
- **Arjun (SM):** *"Great—let's keep `AIR-301a`, `AIR-301b`, and `AIR-301c` linked under the same Epic (`EPIC-REBOOK`) in JIRA so stakeholders still see the full feature."*

---

## 5. Refined Next-Sprint Backlog Summary

| Story ID | User Story | Points (SP) | Status |
| --- | --- | --- | --- |
| `AIR-301a` | Search eligible alternate flights (same route, next 48 hrs) | **3 SP** | Refined & Ready |
| `AIR-301b` | Calculate & display fare difference summary | **3 SP** | Refined & Ready |
| `AIR-301c` | Confirm flight swap & reissue updated itinerary | **5 SP** | Refined & Ready *(note dependency on live `AIR-203` payment flow for paid diffs)* |
| `AIR-302` | Multi-passenger group check-in (up to 6 on one PNR) | **8 SP** | Refined & Ready |
| `AIR-303` | Special assistance request (wheelchair & meal) | **5 SP** | Refined & Ready |
| `AIR-304` | Passport/visa ≥6-month validity check (international) | **5 SP** | Refined & Ready |
| `AIR-305` | Apple/Google Wallet pass export | **3 SP** | Refined & Ready |
| **Total** | **7 ready stories (from original top 5)** | **32 SP** | Matches 8-day team capacity (`32 SP`) |

