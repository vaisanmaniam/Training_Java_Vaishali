# Task 6: Sprint Retrospective & Definition of Done Mapped to Build Pipeline
## Part A: Sprint 4 Retrospective

- **Duration:** 45 minutes (Day 10, after Sprint Review)
- **Facilitator:** Vikram Joshi (Scrum Master)
- **Participants:** All 5 developers + Meera Rao (PO, joined briefly for scope-swap input)

### 1. What Went Well
- **Clean handling of the Day 4 scope change:** Instead of panicking or silently adding 5 extra points, the team pushed back professionally, sized `WAL-111`, and swapped out `WAL-105` (no sunk code) with PO approval.
- **Quick unblocking during stand-up:** Sneha's local Docker port conflict (`IMP-WAL-02`) was flagged at 9:30 AM and fixed within 45 minutes through pairing.
- **Concurrency bug caught *before* release:** Karthik's negative/race-condition test suite caught a double-debit bug on `WAL-103` on Day 8 instead of letting it reach production.
- **All 23 SP reached Done:** Core funding, P2P transfer, transaction history, and refund-to-wallet all shipped meeting DoD.

### 2. What to Improve
- **Local dev setup friction:** New or updated Docker configs (`port 5432` conflict) aren't documented clearly enough, costing time during sprints.
- **Heavy end-of-sprint crunch:** **10 SP (43% of the sprint)** moved to *Done* on Days 9–10. Larger 5-point stories stayed in *In Progress* together for too long before QA even saw them.
- **External API documentation gaps:** Missing timeout code rules (`U-19`) only surfaced on Day 3 when coding started instead of during Backlog Refinement.

### 3. Two Action Items (With Owners & Success Criteria)

| # | Action Item | Owner | Due / Target | How We Know It Worked |
| --- | --- | --- | --- | --- |
| **1** | Add a **Docker setup check + `.env.local` port-override guide** to the repo `README.md` and run one `docker-compose` smoke script during Sprint 5 kickoff. | **Sneha Iyer** *(paired with Karthik Nair)* | Before Sprint 5, Day 2 | Zero local environment/port-conflict blockers logged across Sprint 5 stand-ups. |
| **2** | Enforce a **"Refinement Readiness Check" + smaller story slicing:** every external API dependency must have error codes confirmed *before* sprint start, and no developer holds more than 1 `In Progress` story simultaneously (WIP limit = 1 per dev / max 2 stories in QA). | **Vikram Joshi (SM)** & **Meera Rao (PO)** | Starting Sprint 5 Refinement | At least **60% of committed SP** reaches *Done* by **Day 7** (reducing Days 9–10 crunch from 43% to ≤25%). |

---

## Part B: Definition of Done (DoD) Mapped to the Build Pipeline

*(Half-page mapping connecting Agile quality promises to concrete CI/CD gates.)*

A Definition of Done only works when the team doesn't have to rely on memory to enforce it. Below is how our PayNest **Definition of Done** maps directly onto our **4-stage CI/CD pipeline** (`Build → Test → Review → Merge`) using **GitHub Actions + Maven + React/Vite**.

| Pipeline Stage | Automated / Manual Checks Run | Definition of Done Criteria Enforced | Fail Behavior (Gate) |
| --- | --- | --- | --- |
| **1. Build** | `mvn clean compile -DskipTests`, `npm run build`, dependency vulnerability check (`OWASP Dependency-Check` / `npm audit`), Checkstyle / ESLint formatting. | Code compiles cleanly with zero errors; no broken imports; follows team coding/style guidelines; no known critical vulnerable dependency added. | Pipeline turns **red**; developer must fix compile/lint errors before tests or review even start. |
| **2. Test** | `mvn test` (JUnit 5 + Mockito), Testcontainers integration tests (Postgres), `npm test` (React Testing Library), JaCoCo coverage report (`≥ 80%` on changed service code). | All unit, API, and integration tests pass—including edge cases like duplicate idempotency keys & concurrent P2P transfers; minimum coverage met. | Build fails; PR **cannot** be merged; author investigates failing tests instead of skipping them. |
| **3. Review** | SonarQube quality gate (0 new blocker/critical bugs, no hardcoded secrets/tokens) + **mandatory human PR review** (minimum 1 peer approval verifying logic, security, `@Transactional` safety, and acceptance criteria). | Code is readable, maintainable, peer-reviewed, free of leaked credentials, and satisfies every user story Acceptance Criterion (AC). | GitHub branch protection blocks merge until SonarQube passes **and** at least 1 reviewer approves with all comments resolved. |
| **4. Merge** | Squash/merge into `develop` (or `main`), auto-tag build artifact, auto-deploy to **Staging** environment, run quick smoke health check (`/actuator/health`), update linked JIRA ticket status. | Code is integrated cleanly on the shared branch, deployable without manual patching, verified on Staging, and ready for PO acceptance / Sprint Review demo. | If post-merge smoke test fails, pipeline alerts the team Slack channel immediately and rolls back staging image / opens fix-forward task. |

### Why this mapping matters in real life
- **Build & Test** catch objective mistakes in 2–4 minutes so peer reviewers don't waste time pointing out missing semicolons or broken builds.
- **Review** focuses human brainpower on business logic (like race conditions in wallet refunds) that automation cannot fully judge.
- **Merge → Staging** ensures "Done" truly means **potentially releasable**, not just *"works on my laptop."*
