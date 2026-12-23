# Task 2: Sprint Goal, Selected Stories & Definition of Ready (DoR) Check

## 1. Sprint 5 Goal

> **Sprint 5 Goal:** Deliver a complete **end-to-end web check-in flow** for SkyHop passengers—booking lookup, interactive seat selection (standard and paid upgrade), baggage declaration, boarding pass generation, and confirmation notification—ready for **staging UAT** with **all acceptance criteria verified** and **zero P1/critical defects** by Day 8.

*(Note: When the external payment-gateway sandbox goes down mid-sprint, `AIR-203` becomes blocked—we track that openly in Task 3 rather than lowering our quality bar.)*

---

## 2. Selected Sprint Backlog (32 Story Points Total)

| ID | User Story | Priority | Points (SP) | Main Acceptance Focus |
| --- | --- | --- | --- | --- |
| `AIR-201` | Retrieve passenger booking using 6-character PNR and last name | High (P1) | 3 | Exact match lookup, friendly error for invalid PNR, case-insensitive input. |
| `AIR-202` | Interactive seat map and standard (free) seat selection | High (P1) | 8 | Real-time seat availability, occupied seats disabled, temporary seat lock. |
| `AIR-203` | Paid seat upgrade (extra legroom / business) via payment gateway | High (P1) | 8 | Price diff shown, sandbox checkout redirect, seat confirmed only after payment success callback. |
| `AIR-204` | Baggage allowance & restricted-items declaration step | Medium (P2) | 3 | Checkbox mandatory before boarding pass step; displays route cabin/check-in limit. |
| `AIR-205` | Generate digital boarding pass (PDF download + QR code) | High (P1) | 5 | Includes name, flight, gate/seat, PNR, scannable QR code, printable A4/mobile layout. |
| `AIR-206` | Send web check-in confirmation via email & SMS | Medium (P2) | 5 | Triggered within 30s of completion; attaches/links boarding pass; retry on transient failure. |

**Total check:** `3 + 8 + 8 + 3 + 5 + 5 = 32 SP` — exact match to the committed capacity from Task 1.

---

## 3. Team Definition of Ready (DoR) Criteria

Before any story enters a sprint, SkyHop checks **6 practical DoR criteria**:
1. **User Story format & business value** clearly written (`As a… I want… So that…`).
2. **Testable Acceptance Criteria (AC)** agreed with PO (using Given–When–Then or clear bullet checks).
3. **Sized in story points** by developers (`≤ 8 SP`; anything larger gets split first).
4. **Dependencies & test environments** identified and confirmed available.
5. **UI/API design clarity** (wireframes or endpoint contract linked; no major open questions).
6. **Testability** confirmed by QA (test data like dummy PNRs available).

---

## 4. DoR Check for Every Selected Story

| Story ID | Story Clear? | AC Testable? | Sized (`≤8 SP`)? | Dependencies / Env Ready? | UI / API Ready? | Test Data Ready? | Overall DoR Status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `AIR-201` (3 SP) | ✅ Yes | ✅ Yes | ✅ 3 SP | ✅ PNR mock service live | ✅ Figma + OpenAPI linked | ✅ 10 test PNRs seeded | **READY** |
| `AIR-202` (8 SP) | ✅ Yes | ✅ Yes | ✅ 8 SP *(edge of limit — watched closely)* | ✅ Seat inventory API live | ✅ Seat-map SVG spec approved | ✅ Aircraft layouts A320/B737 ready | **READY** |
| `AIR-203` (8 SP) | ✅ Yes | ✅ Yes | ✅ 8 SP | ⚠️ Sandbox credentials verified **at Day 1 kickoff** *(went down later mid-sprint)* | ✅ Payment redirect flow agreed | ✅ Test card numbers shared | **READY at Planning** *(externally blocked mid-sprint)* |
| `AIR-204` (3 SP) | ✅ Yes | ✅ Yes | ✅ 3 SP | ✅ No external dependency | ✅ Simple form wireframe | ✅ Domestic/intl rules sheet linked | **READY** |
| `AIR-205` (5 SP) | ✅ Yes | ✅ Yes | ✅ 5 SP | ✅ PDF/QR library approved (`iText` / `ZXing`) | ✅ Boarding pass template signed off | ✅ Sample passenger payloads ready | **READY** |
| `AIR-206` (5 SP) | ✅ Yes | ✅ Yes | ✅ 5 SP | ✅ Staging SMTP & SMS sandbox keys active | ✅ Email/SMS templates approved | ✅ Test inbox + dummy numbers ready | **READY** |

### Why documenting `AIR-203` as "Ready at Planning" matters
A common mistake students make is saying *"AIR-203 failed DoR."* **Not in this scenario!** At Sprint Planning, the sandbox *was* confirmed up and credentials worked. It became **unavailable mid-sprint**, which makes it an **impediment (runtime dependency outage)**, not a planning failure. Still, in the future, SkyHop can strengthen its DoR/Resilience check by asking: *"Do we have a local WireMock fallback if the external sandbox drops?"*

---
