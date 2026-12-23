# Task 6: How Automation (Unit Tests, Linting & CI/CD Pipeline) Supports the Definition of Done

## 1. Why a Checklist Alone Isn't Enough

Every Scrum team has a Definition of Done written down somewhere (*"code compiles, follows style rules, tests pass, reviewed, deployable"*). On Day 9 or Day 10 when launch pressure hits—like getting `LRN-410a` (certificate download) out for marketing—it's tempting to skip checks mentally. **Automation turns DoD items from "good intentions" into fast, objective gates** that run the exact same way on every Pull Request.

---

## 2. How Each Automation Layer Enforces DoD

### 1. Automated Unit Tests (`JUnit 5`, `Mockito`, `React Testing Library`)
- **DoD criteria supported:** *"Core logic and edge cases work correctly; no regression introduced; minimum test coverage met."*
- **What it actually checks on LearnSphere:**
  - `LRN-402`: Progress bar hits exactly `100%` (not `99%` or `101%`) when the final lesson is completed.
  - `LRN-403`: MCQ quiz scores correctly and ignores duplicate rapid submissions.
  - `LRN-410a`: Certificate PDF endpoint returns `403 Forbidden` if course progress is `< 100%` and generates a valid PDF when `== 100%`.
- **Why it beats manual-only testing:** Runs in **seconds** on every push, catches accidental breakage immediately, and frees QA (Neha) to focus on exploratory and real-user flows instead of re-clicking basic happy paths.

### 2. Linting & Static Checks (`Checkstyle` / `Spotless`, `ESLint`, `Prettier`)
- **DoD criteria supported:** *"Code follows team formatting, readability, and basic static-quality standards."*
- **What it catches automatically:** Unused imports, inconsistent indentation, missing `null` risks, dead variables, React hook dependency bugs, and accidental `System.out.println` or `console.log` leftovers.
- **Why teams appreciate it:** Peer reviewers stop wasting 20 minutes arguing about braces or naming spacing—review comments stay focused on real design and business-logic questions.

### 3. CI/CD Pipeline (`GitHub Actions` / `Jenkins`)
- **DoD criteria supported:** *"Code integrates cleanly on the shared branch, builds reproducibly, passes all automated checks, and is potentially releasable."*
- **What it ties together on every PR:**
  1. **Checkout & Build** (`mvn clean compile`, `npm run build`) — proves it doesn't just *"work on Devansh's laptop."*
  2. **Lint** (`Checkstyle`, `ESLint`) — blocks messy/risky style issues early.
  3. **Test + Coverage** (`mvn test`, `JaCoCo ≥ 80%`) — blocks merging if any unit test fails or coverage drops.
  4. **Artifact / Staging Deploy** — after peer approval & merge, auto-deploys to Staging so PO Sanjay can review real running software during Sprint Review.
- **Important guardrail:** **Branch protection** prevents merging a red PR—keeping the Sprint's "Done" column trustworthy.

---

## 3. Quick Mapping Table

| Definition of Done Item | Supported By | Automated or Manual? |
| --- | --- | --- |
| Cleanly compiles with no dependency breaks | CI/CD Build step | Automated |
| Follows Java/React coding standards | Linting (`Checkstyle` / `ESLint`) | Automated |
| Business logic & edge cases verified | Unit tests (`JUnit` / `Mockito` / RTL) + coverage | Automated |
| No regression across existing features | CI/CD running full test suite on every PR | Automated |
| Design quality, security logic, readability | Peer Pull Request review | Manual (human judgement) |
| Real external integration & UX feel | Staging deployment + exploratory QA + PO check | Hybrid (auto-deploy + manual check) |

---

## 4. What Automation Does *Not* Replace
Automation guarantees **repeatability and speed**, not perfect product judgement. Unit tests won't tell you if a certificate PDF looks cramped on a phone screen, and a linter won't notice that `LRN-406` still needs live Notification Service testing—that's why automated gates work *alongside* peer review, QA exploratory testing, and honest Sprint Review acceptance.

---
