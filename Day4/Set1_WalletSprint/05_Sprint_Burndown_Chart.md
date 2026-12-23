# Task 5: 10-Day Sprint Burndown Chart & Trend Interpretation
## 1. Sprint Parameters

- **Total Sprint Scope:** **23 SP** (maintained after the Day 4 equal-size swap: `-5 SP` + `+5 SP`)
- **Sprint Length:** **10 working days**
- **Ideal Daily Burn Rate:** `23 ÷ 10 = 2.3 SP / day`

Formula for each day:

$$\text{Ideal Remaining}_d = 23 - (2.3 \times d)$$

$$\text{Actual Remaining}_d = \text{Total Scope} - \sum_{i=1}^{d} \text{Completed Today}_i$$

---

## 2. 10-Day Completed & Remaining Points Table *(Simulated)*

| Day | Ideal Remaining (SP) | Completed Today (SP) | Cumulative Completed (SP) | Actual Remaining (SP) | Variance (`Actual - Ideal`) | What Happened That Day |
| --- | --- | --- | --- | --- | --- | --- |
| Day 0 (Start) | 23.0 | 0 | 0 | 23 | 0.0 | Sprint 4 kicks off with 23 SP committed |
| Day 1 | 20.7 | 0 | 0 | 23 | +2.3 | Task breakdown, local setup, API design |
| Day 2 | 18.4 | 2 | 2 | 21 | +2.6 | `WAL-106` (2 SP) completed & merged |
| Day 3 | 16.1 | 0 | 2 | 21 | +4.9 | Active dev on `WAL-101/102/103`; minor Docker & `U-19` blockers |
| Day 4 | 13.8 | 3 | 5 | 18 | +4.2 | `WAL-102` (3 SP) Done. Swap: `WAL-105` (-5 SP) out, `WAL-111` (+5 SP) in |
| Day 5 | 11.5 | 0 | 5 | 18 | +6.5 | Team absorbs `WAL-111` webhook specs; `WAL-101` in QA |
| Day 6 | 9.2 | 5 | 10 | 13 | +3.8 | `WAL-101` (5 SP) passes tests & merges |
| Day 7 | 6.9 | 3 | 13 | 10 | +3.1 | `WAL-104` (3 SP) completed |
| Day 8 | 4.6 | 0 | 13 | 10 | +5.4 | Caught concurrency race bug in `WAL-103` during tests; fixed late Day 8 |
| Day 9 | 2.3 | 5 | 18 | 5 | +2.7 | `WAL-103` (5 SP) verified Done after locking fix |
| Day 10 | 0.0 | 5 | 23 | 0 | 0.0 | `WAL-111` (5 SP) passes QA & merges before Sprint Review |

### Arithmetic Verification
- Completed stories sum: `2 (WAL-106) + 3 (WAL-102) + 5 (WAL-101) + 3 (WAL-104) + 5 (WAL-103) + 5 (WAL-111) = 23 SP`
- Final remaining points: `23 - 23 = 0 SP`

---

## 3. Sprint Burndown Chart

### Visual Chart (Mermaid)

```mermaid
xychart-beta
    title "Sprint 4 Burndown Chart (Simulated - 23 SP, 10 Days)"
    x-axis ["D0", "D1", "D2", "D3", "D4", "D5", "D6", "D7", "D8", "D9", "D10"]
    y-axis "Remaining Story Points (SP)" 0 --> 25
    line [23.0, 20.7, 18.4, 16.1, 13.8, 11.5, 9.2, 6.9, 4.6, 2.3, 0.0]
    line [23, 23, 21, 21, 18, 18, 13, 10, 10, 5, 0]
```

*(Top straight descending line = **Ideal Remaining**; stepped line = **Actual Remaining**.)*

### Text Fallback Chart (Works in Any Markdown Viewer)

```text
SP
24 | *  (D0: Ideal=23.0, Actual=23)
22 |  \==*
20 |      \  *==*   (D3: +4.9 behind ideal)
18 |       \     \==*==*   (D4 swap / D5: +6.5 max lag)
16 |                    \
14 |                     \
12 |                  \   *   (D6: WAL-101 done!)
10 |                   \   \==*==*   (D8: P2P bug fix)
 8 |                        \     \
 6 |                         \     \
 4 |                          \     *   (D9: WAL-103 done!)
 2 |                           \     \
 0 +----------------------------------*  (D10: 0 SP left)
     D0 D1 D2 D3 D4 D5 D6 D7 D8 D9 D10
```

---

## 4. Trend Interpretation

1. **Staircase pattern is normal (not a sign of laziness):**
   Story points only burn down when a story reaches **100% Done** (passes code review, tests, and DoD). Flat lines on Days 1, 3, 5, and 8 don't mean zero progress—they mean multiple 5-point stories were moving through coding and QA together.
2. **Behind the ideal line during Days 1–5 (peak lag: `+6.5 SP` on Day 5):**
   - Day 1 was kickoff and API design.
   - Day 3 had two small impediments (Sneha's Docker conflict and the `U-19` gateway timeout question).
   - Day 4 introduced the `WAL-111` swap—even though net story points didn't change, context switching to clarify refund webhook rules took ~half a day of team attention.
3. **Healthy recovery from Day 6 onward:**
   Once `WAL-101` (5 SP) landed on Day 6, it unlocked `WAL-111` and removed a lot of shared foundation work. Steady finishes on Days 6, 7, 9, and 10 brought remaining points down to **0 SP**.
4. **Warning sign to discuss in Retrospective (Day 8–10 crunch):**
   Burning **10 SP across the final two days (43% of the sprint!)** is risky. If `WAL-111` had hit one more QA defect on Day 10 morning, it would have spilled into Sprint 5. Breaking 5-point stories smaller (into 2–3 SP slices) and finishing integration testing earlier will flatten that end-of-sprint rush.
5. **What the burndown hides (good trainer talking point):**
   A standard burndown chart only shows remaining scope. It does *not* automatically explain *why* Day 4 stayed flat—so we must always read it alongside the Sprint Notes / JIRA Sprint Report (which marks scope swaps).

