# Task 3: Blocked Developer's Stand-up Update & Scrum Master Follow-up

## 1. Context (Sprint 6 — Day 7 Stand-up)

- **Time:** 10:00 AM (15-minute Daily Stand-up)
- **Story Affected:** `LRN-406` — Email reminder for inactive learners (7-day inactivity, **3 SP**)
- **Root Cause:** LearnSphere's reminder job must call the company's shared **Notification Service** endpoint (`POST /v2/notifications/send`). On Day 2 they promised the updated v2 OpenAPI/Swagger contract (payload fields, auth header, rate-limit codes). By Day 7 morning, it **still hasn't been shared**—only an outdated v1 doc exists, which rejects our batch-email template IDs.

---

## 2. Blocked Developer's Stand-up Update (Devansh Mehta)

- **Yesterday:**
  *"I finished the scheduled query that detects learners inactive for 7 days (`last_active_at < now() - 7d`) and skips anyone who unsubscribed. I also drafted the service interface and unit tests for the retry logic."*
- **Today:**
  *"I planned to implement the real HTTP client calling the Notification Service and run end-to-end tests in Staging so Neha could start QA on `LRN-406` by this afternoon."*
- **Impediment (BLOCKED):**
  *"I'm **blocked on the missing v2 API contract** from the Platform Notification team. I still don't know the exact JSON field names for `templateId` / `variables`, whether auth uses an API key or OAuth token, or which status code means 'rate-limited vs. permanent bounce.' I sent two Slack messages yesterday with no response. Without that spec, any client code I write right now is pure guessing."*
- **Call for help:**
  *"`@Pooja`, can you help escalate to the Notification team lead today? Otherwise `LRN-406` won't finish QA before Day 10."*

### Quick Peer Input During Stand-up (20 seconds)
- **Kavya (Backend):** *"Keep the HTTP adapter behind your `EmailSender` interface with a temporary stub—that way we don't block the scheduler tests while Pooja gets the real spec."*

---

## 3. Why Devansh's Update Is Effective
- **Specific, not vague:** Instead of saying *"still waiting on another team"*, he names the exact missing items (`templateId` JSON schema, auth method, rate-limit error codes).
- **Clear impact:** Ties the blocker directly to `LRN-406` QA handoff and Day 10 deadline.
- **No rambling:** Saves solutioning for right after stand-up so the rest of the team (working on `LRN-403` quiz and `LRN-410a` PDF certificate) finishes on time.

---

## 4. Scrum Master's Follow-up Action Plan (Pooja Kulkarni)

| Time Window | Action Taken by Pooja (SM) | Purpose / Outcome |
| --- | --- | --- |
| **10:15 AM (Immediate — 15 min after stand-up)** | Flag `LRN-406` as **Blocked** on the JIRA board (`IMP-LRN-01`) and ask Devansh for the exact 3 questions + link to the old v1 doc. | Makes blocker visible to the whole team and prepares a tight, answerable ask (no back-and-forth emails). |
| **10:30 AM** | Message **Platform Notification Team's Scrum Master & Tech Lead** directly (plus tag in `#platform-api-support`), **not** just an individual engineer who might be off/busy. | Escalating peer-to-peer SM-to-SM usually cuts through buried Slack threads quickly. |
| **10:45 AM** | Set up a quick **15-min unblocking alignment** with Devansh & Kavya: confirm the internal scheduler logic, retry policy, and unit tests stay wrapped behind an `EmailSender` interface + mock stub so internal code moves forward cleanly. | Keeps waste low while waiting — *without* faking integration Done! |
| **01:30 PM (3-hour check)** | If no contract yet, **escalate to Engineering Manager** owning both teams and request either: (a) the v2 OpenAPI JSON file today, or (b) written confirmation to safely target v1 temporarily. | Prevents losing an entire extra day silently waiting. |
| **04:00 PM (Update PO & Team)** | Update **Sanjay Nair (PO)** transparently: *"Even if the contract lands tomorrow morning (Day 8), live integration + QA will be tight before Day 10."* Note risk of `LRN-406` carrying over. | No surprises on Sprint Review day! |
| **Retrospective Capture** | Log this for Sprint 6 Retro: **DoR gap!** External API contracts must be attached *before* Sprint Planning — not promised "early in the sprint." | Turns a one-time annoyance into a lasting team improvement. |

### Actual Resolution Note (Sets Up Task 4 Consistently!)
In our simulation, the v2 OpenAPI contract finally arrives **Day 8 afternoon (~1.5 days lost)**. Devansh completes the HTTP adapter and unit tests on Day 9, pushing `LRN-406` to **80% done** by Day 10 end-of-sprint — live staging integration testing & QA sign-off remain open (handled honestly in [04_Sprint_Velocity_Calculation.md](file:///c:/Users/vaishali/OneDrive/Desktop/Day4/Set3_LearnSphere/04_Sprint_Velocity_Calculation.md)).
