# Task 5: Sprint Review Agenda & Demonstration Script

## 1. Sprint 5 Review Logistics

- **When:** Sprint 5, Day 8 — **03:00 PM – 04:00 PM IST** (`09:30 AM – 10:30 AM GMT`, scheduled inside the shared overlap window for Pune & London)
- **Duration:** **60 minutes** (appropriate for an 8-day sprint)
- **Attendees:** Scrum Team (6 devs + Ritu Kapoor PO + Arjun Mehta SM), Airport Ground Ops Lead, Customer Support Lead, Airline Payments Lead (invited specifically for `IMP-AIR-01` visibility)
- **Environment:** **Staging URL** (`staging-checkin.skyhop.example` — simulated placeholder; never demo from a developer's laptop!)
- **Honest Sprint Outcome Summary:**
  - Committed: **32 SP** (6 stories)
  - Completed & meeting DoD: **24 SP** (`AIR-201`, `AIR-202`, `AIR-204`, `AIR-205`, `AIR-206`)
  - **Not Done / Pending Live Verification:** **8 SP** (`AIR-203` — Paid seat upgrade, blocked by external PayWing sandbox outage `IMP-AIR-01`; *only the WireMock stubbed UI preview is shown — clearly labeled NOT ready for release*)

---

## 2. Timed Sprint Review Agenda (60 Minutes)

| Time | Duration | Agenda Item | Lead | Purpose |
| --- | --- | --- | --- | --- |
| `00–05 min` | 5 min | Welcome, Sprint 5 Goal & Outcome Summary | Arjun Mehta (SM) | Set expectations: what hit **Done** (24 SP) vs. what stayed blocked (`AIR-203`, 8 SP). |
| `05–10 min` | 5 min | Product Context & Stakeholder Focus Areas | Ritu Kapoor (PO) | Explain what feedback matters most before UAT & Sprint 6. |
| `10–35 min` | 25 min | **Live Staging Demo** (mapped to Acceptance Criteria) | Priya, Ananya, Siddharth, Oliver | Walk through real check-in journey using test PNRs (`SH4K9P`, `SH7M2Q`). |
| `35–42 min` | 7 min | Transparency Update on `AIR-203` & `IMP-AIR-01` | Nikhil Verma & Arjun | Show stubbed upgrade flow briefly, share vendor ETA, clarify live sign-off plan. |
| `42–52 min` | 10 min | Stakeholder Q&A & Feedback Capture | All (notes by Arjun) | Gather usability feedback, new edge cases, or priority shifts. |
| `52–60 min` | 8 min | Sprint 6 Preview (`AIR-301a–c` to `AIR-305`) & Wrap-up | Ritu Kapoor (PO) | Preview refined self-service rebooking slices & confirm next review date. |

---

## 3. Demonstration Script Mapped to Acceptance Criteria

### Story 1: `AIR-201` — Retrieve Booking via PNR & Last Name *(3 SP — Done | Presenter: Priya)*

| Step | Demo Action | Acceptance Criteria (Given–When–Then) | Expected Live Result |
| --- | --- | --- | --- |
| 1a | Enter invalid PNR `ZZ0000` + `Kapoor` and submit. | **Given** an unknown PNR, **when** user clicks *Find Booking*, **then** display a friendly error without revealing account info. | Message: *"We couldn't find a booking matching that PNR and last name."* HTTP 404 handled cleanly. |
| 1b | Enter lowercase `sh4k9p` + `sharma` (case-insensitive). | **Given** valid lowercase inputs, **when** submitted, **then** system trims spaces, uppercases PNR, and loads booking summary. | Flight `SH-204 (PNQ → DEL)`, departure time, passenger name & check-in status appear. |

### Story 2: `AIR-202` — Interactive Seat Map & Standard Seat Selection *(8 SP — Done | Presenter: Ananya)*

| Step | Demo Action | Acceptance Criteria (Given–When–Then) | Expected Live Result |
| --- | --- | --- | --- |
| 2a | Open seat map for flight `SH-204`. | **Given** an A320 seat layout, **when** map renders, **then** occupied seats are greyed out/disabled and legend distinguishes free vs. paid seats. | Seats `12A`, `12B` disabled; free standard seats clickable. |
| 2b | Select free seat `14C` and confirm. | **Given** an available standard seat, **when** passenger selects and confirms it, **then** seat is locked for that PNR and cannot be picked by a second session. | Opening a second browser tab with PNR `SH7M2Q` immediately shows `14C` as unavailable/locked. |

### Story 3: `AIR-204` — Baggage & Restricted-Items Declaration *(3 SP — Done | Presenter: Hannah)*

| Step | Demo Action | Acceptance Criteria (Given–When–Then) | Expected Live Result |
| --- | --- | --- | --- |
| 3a | Try clicking *Continue* without checking the dangerous-goods box. | **Given** declaration unchecked, **when** user clicks *Continue*, **then** navigation is blocked with clear inline validation. | Inline prompt highlights checkbox (*"Please confirm restricted items declaration"*). |
| 3b | Check box and verify route allowance (domestic: 15 kg check-in / 7 kg cabin). | **Given** box checked, **when** user continues, **then** correct route baggage limit displays and step advances to boarding pass. | Smooth transition to `AIR-205` generation screen. |

### Story 4: `AIR-205` — Digital Boarding Pass (PDF + QR Code) *(5 SP — Done | Presenter: Siddharth)*

| Step | Demo Action | Acceptance Criteria (Given–When–Then) | Expected Live Result |
| --- | --- | --- | --- |
| 4a | Click *Download Boarding Pass (PDF)*. | **Given** check-in complete, **when** user downloads PDF, **then** PDF displays passenger name, flight, seat `14C`, PNR `SH4K9P`, gate info, and QR code. | Clean single-page PDF opens; QR scans cleanly on Siddharth's phone camera returning encoded PNR + flight token. |

### Story 5: `AIR-206` — Email / SMS Check-in Confirmation *(5 SP — Done | Presenter: Oliver)*

| Step | Demo Action | Acceptance Criteria (Given–When–Then) | Expected Live Result |
| --- | --- | --- | --- |
| 5a | Check staging inbox (`MailHog` / test mailbox) and SMS sandbox log. | **Given** successful check-in, **when** completed, **then** confirmation email + SMS fire within **30 seconds** with boarding pass link/attachment. | Timestamp shows email delivered in **~4 seconds** with working PDF attachment and SMS log entry recorded. |

### Transparency Preview: `AIR-203` — Paid Seat Upgrade *(8 SP — NOT Done / Blocked | Presenter: Nikhil)*

- **Label spoken aloud & on screen:** *"STUBBED PREVIEW ONLY (WireMock) — NOT approved for production or marked Done."*
- Briefly show selecting extra-legroom seat `1A`, viewing ₹1,200 price difference, clicking *Proceed to Pay*, and hitting our WireMock success/failure simulation.
- State clearly: **Next step** is live PayWing sandbox verification once `IMP-AIR-01` resolves, followed by PO re-acceptance.

---

## 4. Feedback Capture Template (Used Live in the Meeting)

| Feedback Item | Raised By | Type (Bug / UX / New Scope) | Follow-up Action |
| --- | --- | --- | --- |
| *(Example)* Ground ops suggests making the seat number font 25% larger on the PDF boarding pass for faster gate scanning. | Airport Ops Lead | UX Enhancement | PO adds minor story to Sprint 6/7 backlog (does not block Sprint 5 Done). |

