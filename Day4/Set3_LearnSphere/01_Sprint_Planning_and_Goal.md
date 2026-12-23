# Task 1: Sprint Planning & Sprint Goal (30-Point Velocity)

## 1. Team & Sprint Snapshot (Simulated Roster)

- **Product:** **LearnSphere** — E-Learning Platform
- **Sprint:** Sprint 6 — **10 working days** (Days 1–10)
- **Historical Velocity (official):** **30 story points**
- **Team Members (5 Developers):**
  - Kavya Krishnan (Backend — Course & Progress APIs)
  - Rahul Bose (Frontend — React Video Player & Student Dashboard)
  - Tanvi Joshi (Full-stack — Quiz & Assessment Engine)
  - Devansh Mehta (Backend — Notifications & External Integrations)
  - Neha Gupta (QA Automation & Frontend)
- **Product Owner:** Sanjay Nair
- **Scrum Master:** Pooja Kulkarni

---

## 2. Product Backlog & Sprint 6 Selection *(Simulated Backlog)*

| ID | User Story | Priority | Points (SP) | Selected for Sprint 6? | Reason |
| --- | --- | --- | --- | --- | --- |
| `LRN-401` | Course video player with resume-from-last-position | High (P1) | 8 | **Yes** | Core learning experience; highest learner value. |
| `LRN-402` | Lesson completion tracking & course progress bar (%) | High (P1) | 5 | **Yes** | Required for learners to know how much course remains (and later unlocks certificate eligibility!). |
| `LRN-403` | End-of-module MCQ quiz with instant score feedback | High (P1) | 8 | **Yes** | Core assessment flow needed before course launch. |
| `LRN-404` | Bookmark lessons for quick revision | Medium (P2) | 3 | **Yes** | Small, well-defined study aid with zero external dependencies. |
| `LRN-405` | Course rating & student text review submission | Medium (P2) | 3 | **Yes** | Useful post-launch social proof, lower urgency than core learning loop. |
| `LRN-406` | Email reminder for inactive learners (7-day inactivity) | Low (P3) | 3 | **Yes** | Helps retention; fits cleanly into remaining 3 SP (uses external Notification Service). |
| `LRN-407` | Discussion forum thread replies | Low (P3) | 5 | No | Exceeds 30 SP velocity; planned for Sprint 7. |
| `LRN-408` | Instructor analytics dashboard CSV export | Low (P3) | 8 | No | Not needed for student-facing launch milestone. |
| `LRN-409` | Coupon code support at course checkout | Medium (P2) | 5 | No | Still waiting on finance discount-stacking rules. |

### Total Selected Story Points

`8 (LRN-401) + 5 (LRN-402) + 8 (LRN-403) + 3 (LRN-404) + 3 (LRN-405) + 3 (LRN-406) = 30 SP`

**Exact match to the 30-point velocity** — no over-commitment.

---

## 3. Sprint 6 Goal

> **Sprint 6 Goal:** Give LearnSphere learners a smooth **end-to-end course consumption experience**—watching videos with auto-resume, tracking completion progress, taking instant-feedback module quizzes, and bookmarking lessons—with **all P1 stories (`LRN-401`, `LRN-402`, `LRN-403`) meeting Definition of Done**, **≥80% automated unit test coverage** on new backend logic, and **zero P1 defects** before Day 10 Sprint Review.

### Why the planning team kept `LRN-405` & `LRN-406` outside the core Sprint Goal wording
Both are good 3-point features that fit velocity, but the **real launch-critical value** is video → progress → quiz. Keeping `LRN-405` and `LRN-406` as secondary scope makes trade-offs much clearer if a surprise business request lands mid-sprint (which happens on **Day 6**!).

---

## 4. Sequencing Notes (Why Order Matters)
- `LRN-402` (lesson completion & progress bar) starts **Day 1** because both `LRN-401` (video watch threshold) and future certificate features rely on knowing when a learner hits **100% completion**.
- `LRN-406` (inactive-learner email reminder) has an external dependency on the **Notification Service API contract**—flagged to Devansh to confirm early *(note: spoiler for Task 3 — that contract ends up delayed!)*.



