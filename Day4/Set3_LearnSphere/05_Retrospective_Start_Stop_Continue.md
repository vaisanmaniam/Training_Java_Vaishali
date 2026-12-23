# Task 5: Sprint Retrospective (Start–Stop–Continue) & Three SMART Action Items

## 1. Retrospective Overview

- **Format:** **Start – Stop – Continue** (keeps discussion practical and action-focused instead of turning into a blame session)
- **Facilitator:** Pooja Kulkarni (Scrum Master)
- **Duration:** 45 minutes (Day 10, right after Sprint Review)
- **Sprint 6 Context:** `27 / 30 SP` completed (**90%** predictability), clean Day 6 launch swap (`LRN-405` → `LRN-410a`), and one carry-over (`LRN-406`, 80% done) due to a 1.5-day missing external API contract.

---

## 2. Start – Stop – Continue Board

### 🟢 START (New practices we should begin)
- **Verifying external API contracts *before* Sprint Planning:** Add a hard DoR check requiring the OpenAPI/Swagger link to be attached and reviewed before pulling integration stories like `LRN-406`.
- **Writing an interface + mock adapter on Day 1** whenever a story calls another team's service, so unit tests never stall waiting on external teams.
- **Using a brief mid-sprint stakeholder check-in (Day 5)** to catch upcoming launch requests (like `LRN-410a`) earlier than Day 6 when feasible.

### 🔴 STOP (Habits slowing us down or causing risk)
- **Starting sprint work on external integrations based on verbal promises** (*"they said they'll send the v2 doc early this sprint"*).
- **Letting unanswered cross-team Slack pings sit for 24+ hours** before escalating to the other team's Scrum Master / Tech Lead.
- **Assuming big feature names ("certificate download") must be built all at once** instead of immediately splitting MVP vs. enhancements.

### 🔵 CONTINUE (Things that worked really well)
- **Clean 1-for-1 scope swaps** (`LRN-405` out, `LRN-410a` in) — protected the **30 SP** velocity limit and kept the Sprint Goal safe.
- **Vertical MVP slicing** — shipping basic PDF download (`LRN-410a`, 3 SP) instead of cramming in QR verification + LinkedIn sharing (`LRN-410b`, 5 SP).
- **Honest velocity reporting** — marking `LRN-406` as **0 SP** (27 SP actual velocity) instead of inventing partial credit for an untested 80%-done story.
- **High unit test discipline** — zero critical/P1 bugs escaped on `LRN-401`, `LRN-402`, `LRN-403`, or `LRN-410a`.

---

## 3. Three SMART Action Items

Each action satisfies **S**pecific, **M**easurable, **A**chievable, **R**elevant, and **T**ime-bound:

### Action Item 1 — External API Contract Gate in DoR
- **Statement:** Update LearnSphere's JIRA DoR checklist to add a mandatory field — **`External API Contract Verified (OpenAPI link)`** — and reject any integration story from entering a sprint without it unless the PO explicitly approves a mock-only spike.
- **Specific:** Exact JIRA checklist item + team rule for external integrations.
- **Measurable:** **100%** of integration stories entering Sprint 7+ have a verified contract link attached (target: **0 days lost** to missing specs).
- **Achievable:** Takes ~20 minutes to configure and review during Backlog Refinement.
- **Relevant:** Directly fixes the root cause of `LRN-406` slipping from Sprint 6 at 80%.
- **Time-bound:** Configured by **Pooja Kulkarni (SM)** and **Sanjay Nair (PO)** **before Sprint 7 Planning (Day 1)**.
- **Owner:** **Pooja Kulkarni (SM)** *(with Sanjay Nair)*

### Action Item 2 — 4-Hour Escalation SLA for External Blockers
- **Statement:** Adopt a written team rule in `#learnsphere-dev`: if a cross-team blocker email/Slack message gets **no reply within 4 working hours**, the Scrum Master escalates directly to the external team's SM/Tech Lead instead of waiting until the next day's stand-up.
- **Specific:** Clear time threshold (`4 hrs`) and escalation owner (`SM → peer SM/Lead`).
- **Measurable:** Track response time on every external blocker in the Sprint 7 impediment log; **100% escalated within 4 hrs** and aim for **<1 working day average unblock time**.
- **Achievable:** Requires zero new tools—just discipline and a pinned Slack rule.
- **Relevant:** Cuts multi-day waits like the 1.5-day delay on `LRN-406`.
- **Time-bound:** Documented and pinned in Slack by **Day 2 of Sprint 7**; reviewed at Sprint 7 Retro.
- **Owner:** **Devansh Mehta** *(drafts rule)* & **Pooja Kulkarni (SM)** *(enforces escalation)*

### Action Item 3 — Automated Contract/Mock Fallback Template for Backend Services
- **Statement:** Add one reusable **WireMock / Spring Interface stub template** inside the LearnSphere backend repository (with a short 1-page setup guide) so developers can test external calls offline from Day 1 without blocking CI builds.
- **Specific:** Template package + sample `NotificationClientStub` + README section.
- **Measurable:** At least **1 new external-integration story** (including `LRN-406`'s cleanup or next notification story) runs automated stub tests cleanly in CI (`mvn test` green offline).
- **Achievable:** Small 3–4 hour engineering improvement task inside Sprint 7 buffer.
- **Relevant:** Keeps unit tests and dev flow running smoothly during external delays (while keeping real integration testing required for DoD).
- **Time-bound:** Merged to `develop` by **Sprint 7, Day 5**.
- **Owner:** **Kavya Krishnan** *(paired with Neha Gupta for test review)*

---

## 4. Tracking Follow-Through
The team keeps a quick 2-minute **"Check Previous Retro Actions"** slot at the start of Sprint 7 Retro so these three items don't get forgotten once Sprint 7 gets busy.

