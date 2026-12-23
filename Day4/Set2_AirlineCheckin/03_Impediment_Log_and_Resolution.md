# Task 3: Impediment Log & Scrum Master Resolution Plan

## 1. Complete Impediment Log

| Field | `IMP-AIR-01` *(Primary Blocker)* | `IMP-AIR-02` *(Secondary)* | `IMP-AIR-03` *(Minor)* |
| --- | --- | --- | --- |
| **Date Raised** | Sprint 5, Day 4 (10:15 AM IST) | Sprint 5, Day 2 (03:00 PM IST) | Sprint 5, Day 5 (11:30 AM GMT) |
| **Description** | External **PayWing payment-gateway sandbox** returns `HTTP 503 Service Unavailable` on `/sandbox/v2/checkout/initiate` and webhook callbacks fail to fire. | Test PNR seed script resets seat maps nightly, wiping QA's mid-test seat locks. | Accessibility contrast check feedback from London (`Hannah`) delayed ~18 hrs due to late handoff from Pune (`Ananya`). |
| **Affected Story / Work** | **`AIR-203`** — Paid seat upgrade (8 SP, 25% of Sprint 5 scope). | `AIR-202` — Interactive seat map (8 SP). | `AIR-204` — Baggage declaration UI (3 SP). |
| **Impact** | **High / Critical.** Blocks live end-to-end payment integration, webhook verification, and final QA sign-off for `AIR-203`. If unresolved by Day 6, `AIR-203` cannot meet Definition of Done and risks missing Sprint 5. **Does NOT block** `AIR-201`, `202`, `204`, `205`, `206`. | **Medium.** Caused Siddharth to recreate test states every morning (~30 min lost/day). | **Low.** Minor UI polish delay; no functional block. |
| **Owner** | **Arjun Mehta (Scrum Master)** drives removal; **Nikhil Verma** handles technical verification & mock fallback. | **Oliver Bennett** (DevOps, London). | **Hannah Clarke** & **Ananya Rao**. |
| **Escalation Path** | **Level 1 (Hour 0–2):** Vendor support ticket (PayWing Portal, P1 Severity).<br>**Level 2 (Hour 4):** Escalate to internal **Airline Payments Lead** & vendor **Technical Account Manager (TAM)**.<br>**Level 3 (Day 5 morning):** Escalate to **VP Engineering / Product Director** to trigger SLA review, request alternate sandbox cluster, or formally approve spillover/deferral with PO. | DevOps Slack channel → Engineering Manager (if not fixed within 1 day). | Scrum Master coordinates async handoff window during overlap hours. |
| **Expected Resolution** | Vendor restores sandbox within **24–48 hrs** (Target: **Day 6, 12:00 PM IST**). Interim WireMock stub keeps coding/UI testing moving immediately. | Fixed Day 3 — separate `qa-persist` tag skips nightly wipe. | Resolved Day 5 overlap call — switched to async Figma comments. |
| **Status** | **In Progress / Escalated to Level 2** *(tracked twice daily until green)* | **Resolved** | **Resolved** |

---

## 2. How the Scrum Master Removes `IMP-AIR-01` (Step-by-Step Plan)

Instead of just saying *"I'll follow up with the vendor"*, Arjun executes a structured parallel plan so the team keeps making progress *while* escalation happens:

### Phase 1: Immediate Triage (First 1 Hour — Day 4, 10:15–11:15 AM IST)
1. **Confirm it's actually external:** Ask Nikhil and Oliver to double-check DNS, VPN, expired sandbox API key, and PayWing's public status page so we don't raise a false alarm. *(Confirmed: external `503` outage across all regions.)*
2. **Isolate the blast radius:** Make `AIR-203` visibly flagged as **Blocked** on the JIRA board. Confirm in Slack that `AIR-201`, `202`, `204`, `205`, and `206` have **zero dependency** on PayWing.
3. **Open L1 Vendor Ticket + Capture Evidence:** Log a P1 ticket with exact error timestamps, request IDs, and sandbox merchant ID.

### Phase 2: Keep Development Unblocked Without Faking "Done" (Day 4 Afternoon)
4. **Coordinate a WireMock / Contract-Based Stub:** Arjun asks Nikhil and Oliver to spin up a lightweight **WireMock** container replicating PayWing's known success, declined-card, and timeout callback payloads.
   - **What this unlocks:** Ananya finishes the frontend upgrade modal/spinner; Nikhil finishes controller/service unit tests; Siddharth validates error banners and database rollback logic.
   - **Strict guardrail:** A WireMock test **does NOT count as live payment integration Done.** `AIR-203` cannot be closed until real sandbox callbacks pass.
5. **Rebalance team capacity temporarily:** Move any idle QA hours onto `AIR-202` (seat map edge cases) and `AIR-205` (QR boarding pass scans across mobile cameras) so nobody sits waiting.

### Phase 3: Escalate & Protect Stakeholder Expectations (Day 4 Evening → Day 5)
6. **Escalate to Level 2 after 4 hours:** If the vendor ticket only has an auto-reply, Arjun calls the **Airline Payments Lead** and emails the **PayWing TAM** requesting an ETA and asking if a secondary EU/US staging tenant exists.
7. **Transparent update to Product Owner (Ritu Kapoor):** Clearly lay out the two options if the sandbox isn't back by **Day 6**:
   - **Option A (Recommended):** Keep `AIR-203` in Sprint 5 *only* if sandbox returns by Day 6 noon; otherwise carry `AIR-203` over cleanly to Sprint 6 and demo stubbed UI transparently at Review (labeled *"Pending Live Gateway Verification"*).
   - **Option B:** If business says paid upgrades must ship *with* live tests on Day 8 no matter what, trigger Level 3 escalation with VP Engineering to press vendor SLA.

### Phase 4: Close the Loop & Prevent Repeat Pain
8. Once PayWing is restored, prioritize a **2-hour live smoke & regression run** for `AIR-203`.
9. Bring a retrospective topic for Sprint 5: *"Keep the WireMock contract stub committed in the repo as a permanent offline dev profile + add a daily synthetic health ping to external sandboxes so outages are caught at 7 AM, not mid-test."*

---

## 3. Quick Note on What *Not* to Do
- **Do NOT** test against the **production payment gateway** to bypass a sandbox outage — major security, PCI-DSS, and real-money risk.
- **Do NOT** mark `AIR-203` as **Done** using only mocked responses — that breaks Definition of Done and hides integration defects until release day.

---

