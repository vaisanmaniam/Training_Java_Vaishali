# Task 2: Scope Change Impact Analysis — 'Certificate Download' Request (Day 6)


## 1. Situation Snapshot on Day 6 Morning (4 Working Days Left)

Before assessing the new request, the team checked where Sprint 6 actually stood at the start of **Day 6**:

| Story ID | Points (SP) | Status at Day 6 Morning | Can It Be Swapped Out? |
| --- | --- | --- | --- |
| `LRN-402` (Progress bar %) | 5 | **Done (Day 4)** | No — finished *(and actually enables certificates!)* |
| `LRN-401` (Video resume player) | 8 | **Done (Day 5)** | No — finished & core Sprint Goal |
| `LRN-404` (Bookmark lessons) | 3 | **Done (Day 5)** | No — finished |
| `LRN-403` (Module MCQ quiz) | 8 | **In Progress** (~60% coded) | No — core Sprint Goal & mid-build |
| `LRN-406` (Inactive email reminder) | 3 | **In Progress** (initial service skeleton built) | Risky — partial work already started |
| `LRN-405` (Course rating & review) | 3 | **To Do (0% started)** | **YES — cleanest swap candidate!** |

Remaining work in Days 6–10 *before* the new request: `8 (LRN-403 partial) + 3 (LRN-406) + 3 (LRN-405) = 14 SP` across 4 working days.

---

## 2. Sizing the New Request (`LRN-410`: Certificate Download)

When PO Sanjay Nair asked for *"certificate download for the launch"*, the team resisted blindly saying "yes" or "no" and asked **what the launch *actually* requires on Day 10**.

Splitting the ask revealed two very different scopes:

| Slice | What It Includes | Estimated Size | Fits in 4 Remaining Days? |
| --- | --- | --- | --- |
| **Full Ask (`LRN-410`)** | Branded custom template builder + PDF download + **QR verification code + public verification URL** + **LinkedIn share button** | **8 SP** | **NO.** Would push Sprint 6 to `38 SP` (or force pulling `LRN-403` mid-build!). |
| **Launch MVP (`LRN-410a`)** | **Basic PDF certificate download** unlocked when course progress = `100%` (fixed HTML-to-PDF template showing learner name, course title, completion date, certificate ID) | **3 SP** | **YES — with a 1-for-1 swap!** Reuses `100%` progress flag already finished in `LRN-402`. |
| **Deferred Enhancements (`LRN-410b`)** | QR code + public verification page, LinkedIn share button, instructor custom templates | **5 SP** | **Must wait for Sprint 7.** |

---

## 3. Impact Analysis: Comparing Three Options

| Option | Sprint Total | Impact on Sprint 6 Goal | Risk Level | Verdict |
| --- | --- | --- | --- | --- |
| **Option 1: Add full `LRN-410` (8 SP) with no removal** | **38 SP** (+27% over velocity) | High risk — developers rush `LRN-403` quiz & skip tests, hurting DoD and launch quality. | Very High | **Rejected** |
| **Option 2: Reject entire request until Sprint 7** | 30 SP | Sprint Goal fully safe, **but** marketing launch misses a key customer-facing promise (downloading a basic certificate). | Low tech risk, Medium business risk | Fallback if no swap accepted |
| **Option 3: Split vertically → Swap `LRN-405` (3 SP) OUT, pull `LRN-410a` (3 SP) IN, defer `LRN-410b` (5 SP)** | **30 SP** (0 net SP change) | **Sprint Goal 100% protected** (`LRN-401`, `402`, `403` untouched); launch gets working PDF certificates; quality/DoD intact! | **Low–Medium (managed)** | **Recommended & Accepted** |

---

## 4. Final Scope Decision (Agreed by PO + Developers + SM)

- **What is SWAPPED OUT (returned to top of Sprint 7 backlog):**
  - **`LRN-405` — Course rating & student text review submission (`3 SP`)** — zero code written yet, lowest launch urgency, zero rework cost.
- **What is ADDED to Sprint 6:**
  - **`LRN-410a` — Basic PDF certificate download at 100% course completion (`3 SP`)** — built by Kavya (PDF endpoint using existing `LRN-402` completion API) + Rahul (Download button) + Neha (unit + PDF content tests).
- **What MUST WAIT for Sprint 7:**
  - **`LRN-410b` — QR verification portal, LinkedIn share & custom templates (`5 SP`)** — added near top of Product Backlog, refined during Sprint 7 planning.
  - **`LRN-405` — Course rating & reviews (`3 SP`)** — prioritized right behind launch items for Sprint 7.
  - All other unstarted backlog items (`LRN-407`, `LRN-408`, `LRN-409`).

---

## 5. How the Sprint Goal Is Protected

1. **Zero change to core P1 stories:** `LRN-401` (Done), `LRN-402` (Done), and `LRN-403` (Quiz — active top priority) are completely shielded.
2. **Capacity discipline:** Sprint total stays **30 SP** (`30 - 3 + 3 = 30 SP`). Nobody is asked to work weekend overtime or drop unit tests.
3. **DoD stays non-negotiable:** `LRN-410a` still goes through PR review, unit tests, and QA check—no "quick unreviewed hack."
4. **Transparent trade-off:** The Scrum Master documents the Day 6 swap visibly so Sprint 6 Velocity / Review metrics show *why* `LRN-405` moved out.
5. **No stakeholder bypass:** Sanjay (PO) approved replacing `LRN-405` with `LRN-410a`—he did **not** ask engineers directly to squeeze it in on the side.
