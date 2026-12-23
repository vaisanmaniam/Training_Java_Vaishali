# Task 1: Team Capacity Calculation & Story Point Commitment

## 1. Team & Sprint Context (Simulated Roster)

- **Product:** **SkyHop Airlines** — Web Check-in Portal
- **Sprint:** Sprint 5 (**8 working days** — e.g., shortened due to a company-wide holiday week)
- **Team Members (6 — distributed across 2 time zones, used consistently in Task 6):**
  - **Pune, India (IST, UTC+5:30):** Priya Sharma (Backend), Nikhil Verma (Backend / Payments), Ananya Rao (Frontend), Siddharth Patil (QA Engineer)
  - **London, UK (GMT, UTC+0):** Oliver Bennett (Backend / DevOps), Hannah Clarke (Frontend / Accessibility)
- **Product Owner:** Ritu Kapoor (IST)
- **Scrum Master:** Arjun Mehta (IST)

---

## 2. Step-by-Step Capacity Calculation

### Step 1: Gross Capacity (Ideal Full Days)

$$\text{Gross Capacity} = \text{Members} \times \text{Working Days} \times \text{Hours per Day}$$

- `6 members × 8 working days = 48 person-days`
- `48 person-days × 8 hours/day = 384 gross person-hours`

### Step 2: Apply 70% Focus Factor

Why do we apply a **70% focus factor**? Because nobody codes 8 straight uninterrupted hours every day. The remaining **30% (~2.4 hrs/day)** realistically covers:
- Scrum ceremonies (Daily Stand-up, Refinement, Sprint Review, Retrospective)
- Code reviews & quick Slack/Teams discussions
- Emails, HR/admin overhead, minor environment hiccups, context switching

$$\text{Net Effective Capacity} = 384 \times 0.70 = 268.8\text{ effective person-hours}$$

Rounded neatly: **~269 effective person-hours** (which equals **5.6 effective hours/person/day** — `8 × 0.70 = 5.6`).

*(Note on leave adjustment: if even 1 member took 1 day off during the 8 days, we would subtract `8 × 0.70 = 5.6 hrs` from net capacity. Here we assume 0 planned PTO.)*

### Quick Breakdown by Location

| Location / Time Zone | Members | Working Days | Gross Hours (`× 8h`) | Effective Hours (`× 70%`) |
| --- | --- | --- | --- | --- |
| Pune, India (IST) | 4 | 8 | 256.0 hrs | **179.2 hrs** |
| London, UK (GMT) | 2 | 8 | 128.0 hrs | **89.6 hrs** |
| **Total Team** | **6** | **8** | **384.0 hrs** | **268.8 hrs** |

---

## 3. Deciding How Many Story Points to Commit

Important Scrum reminder: **story points measure relative complexity, risk, and effort—not raw clock hours.** You only connect capacity hours to story points using a **team's own historical baseline** (never a universal rule across different teams).

Assuming SkyHop's team averages **~8 effective hours per story point** (including dev + unit tests + review + QA):

$$\text{Max Estimated Points} = \frac{268.8\text{ hrs}}{8\text{ hrs/SP}} = 33.6\text{ SP}$$

### Commitment Decision: **32 Story Points**

Why **32 SP** instead of 34 SP?
- **Rounding down with a small buffer:** `33.6` rounded up to `34 SP` leaves zero breathing room for bugs or waiting on cross-time-zone answers (`IST` ↔ `GMT`).
- **Matches Fibonacci story slices:** Our top ready stories (`AIR-201` to `AIR-206` in Task 2) add up cleanly to **32 SP**.
- **Buffer left:** `268.8 - (32 × 8) = 12.8 effective hours` (~4.8% slack) for minor defect fixes, pairing, and code-review follow-ups.

### Sensitivity Check (If Trainer Uses a Different Baseline)

| Assumed Effective Hours / SP | Calculated SP (`268.8 ÷ hrs/SP`) | Recommended Safe Commitment |
| --- | --- | --- |
| 6 hrs/SP (faster/simpler stories) | 44.8 SP | 42–43 SP |
| **8 hrs/SP *(chosen baseline)*** | **33.6 SP** | **32 SP** |
| 10 hrs/SP (complex/legacy area) | 26.9 SP | 25–26 SP |

*(Also, if someone mistakenly started with **6 hrs/day** gross and multiplied by 70%, they would get `6 × 8 × 6 × 0.70 = 201.6 hrs` — that double-counts meetings, which is why starting from the standard **8-hour workday** and applying `70%` once is cleaner and more accurate.)*

---
