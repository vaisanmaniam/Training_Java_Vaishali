# Task 4: Sprint Velocity Calculation (Including the 80%-Done Story Rule)

## 1. Sprint 6 End-of-Sprint Completed-Points Table *(Simulated)*

| Story ID | User Story | Planned Points (SP) | Status at Day 10 Close | Completion % | Counted in Sprint 6 Velocity? |
| --- | --- | --- | --- | --- | --- |
| `LRN-401` | Course video player with resume-from-last-position | 8 | **Done** *(meets DoD)* | 100% | **8 SP** |
| `LRN-402` | Lesson completion tracking & progress bar (%) | 5 | **Done** *(meets DoD)* | 100% | **5 SP** |
| `LRN-403` | End-of-module MCQ quiz with instant score feedback | 8 | **Done** *(meets DoD)* | 100% | **8 SP** |
| `LRN-404` | Bookmark lessons for quick revision | 3 | **Done** *(meets DoD)* | 100% | **3 SP** |
| `LRN-410a` | Basic PDF certificate download *(swapped in Day 6 for `LRN-405`, 3 SP)* | 3 | **Done** *(meets DoD)* | 100% | **3 SP** |
| **`LRN-406`** | **Email reminder for inactive learners (7-day inactivity)** | **3** | **In Progress** *(blocked 1.5 days on API contract; staging QA pending)* | **80%** | **0 SP** |
| **Total** | | **30 SP** | **5 Done / 1 Carried Over** | | **27 SP** |

*(Note: `LRN-405` [3 SP] was formally swapped out on Day 6 for `LRN-410a` [3 SP], so Sprint 6's committed total remained **30 SP**.)*

---

## 2. Correct Sprint 6 Velocity Calculation

**Scrum Rule:** Only stories that are **100% Done** (meeting every item of the **Definition of Done**) count toward Sprint Velocity.

$$\text{Sprint 6 Velocity} = 8 + 5 + 8 + 3 + 3 + 0 = \mathbf{27\text{ story points}}$$

### Delivery Metrics Summary
- **Committed Velocity:** `30 SP`
- **Actual Completed Velocity:** **`27 SP`**
- **Predictability (`Actual ÷ Committed`):** `27 ÷ 30 = 90%` *(healthy! Typical good target is 80–100%.)*
- **Carried Over to Sprint 7:** `1 story` (`LRN-406`, **3 SP** — ~20% effort remaining)

---

## 3. Common Mistake to Avoid (Partial Credit Calculation)

A frequent wrong answer is giving partial credit for the 80%-done story:

- ❌ **Wrong formula:** `27 + (80% × 3) = 27 + 2.4 = 29.4 SP`

### Why Scrum strictly forbids counting `2.4 SP`
1. **80% done = 0% shippable to users.** A learner cannot use an email reminder that hasn't passed live Notification Service integration or QA. Software value is binary at sprint close.
2. **Prevents hiding incomplete work:** If teams award 80%–90% every sprint, velocity looks artificially high (`29.4 SP` vs. real `27 SP`) even when finished shippable features are missing.
3. **Avoids double-counting or weird leftovers:** Suppose you claimed `2.4 SP` in Sprint 6. Next sprint when `LRN-406` finishes, do you claim `0.6 SP`? Now forecasting turns messy and stops reflecting how many real stories the team finishes.
4. **Protects Sprint Planning honesty:** Seeing `27 SP` triggers the right question (*"Why did we miss 3 SP?"* → *"External API contract delay!"*) instead of masking it behind `29.4 SP`.

---

## 4. How to Handle the 80%-Done Story (`LRN-406`) in Sprint 7

There are two common team practices when `LRN-406` rolls into Sprint 7:

- **Approach A (Recommended by most Scrum coaches — keep original `3 SP`):**
  Carry `LRN-406` into Sprint 7 **still estimated at 3 SP** (do *not* shrink to `0.6 SP`). Sprint 6 gets **0 SP**, Sprint 7 gets **3 SP** when it truly finishes. Over 3–5 sprints, the rolling average evens out naturally *and* you never waste time re-pointing carryover stories.
  *(When checking Sprint 7 capacity, engineers simply note mentally that ~20% / ~3–4 hrs of work remains.)*
- **Approach B (Split remaining work explicitly):**
  Only if a carried-over story grew much bigger or blocked work must be separated—mark original story as `0 SP` Done and create a tiny QA/integration story for the remainder. (For a clean 3 SP story like `LRN-406` that just needs integration + QA, **Approach A** is cleaner.)

### Rolling Velocity Check (Illustrative Example)
If previous velocity was `30 SP` and Sprint 6 delivered `27 SP`:
- Average of `[30, 27]` = **28.5 SP** (helps avoid blindly over-committing in Sprint 7 while accounting for the known 1-time contract delay).
