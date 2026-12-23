# Task 3: Day 3 Daily Stand-up Updates & Impediment Log

## 1. Stand-up Context

- **Sprint:** Sprint 4 — **Day 3 of 10** (09:30 AM, 15-minute timebox)
- **Sprint Goal check:** Keep `WAL-101` (Top-up), `WAL-102` (History), and `WAL-103` (P2P Transfer) moving smoothly toward Done.
- **Note on sprint state at Day 3 morning:** `WAL-106` (Favourite beneficiaries, 2 SP) was already finished and moved to Done on Day 2. No mid-sprint change has arrived yet—that happens on Day 4.

---

## 2. Day 3 Updates (Three Team Members)

### 1. Aarav Kulkarni (Backend Developer — `WAL-101`)
- **Yesterday:** Finished `WAL-101-T1` (top-up API contract & DTOs) and `WAL-101-T2` (`wallet_transactions` migration with unique `idempotency_key`). Also reviewed Divya's filter query draft for `WAL-102`.
- **Today:** Starting `WAL-101-T3` (Spring Boot top-up service + mock UPI gateway adapter). Aiming to open a draft PR by 4:30 PM so Karthik can look at edge cases early.
- **Impediment:** The mock UPI gateway doc we got doesn't clearly specify how timeout error code **`U-19`** should be handled—should it stay `PENDING` or auto-fail for retry? Not stopping me from writing the happy path today, but I need confirmation before finalizing retry logic.

### 2. Rohan Deshmukh (Frontend Developer — `WAL-102` & `WAL-101`)
- **Yesterday:** Completed the React layout for `WAL-102-T3` (transaction table, credit/debit filter dropdowns, and empty-wallet illustration) using dummy JSON.
- **Today:** Connecting the `WAL-102` screen to Divya's live `/api/v1/wallet/transactions` endpoint and starting the `WAL-101-T4` top-up form layout in the afternoon.
- **Impediment:** No hard blocker yet, just one quick sync needed—my mock uses `txnType` while Divya's draft Swagger doc says `transactionType`. I'll align with her right after stand-up so we don't hit a silly mismatch during integration.

### 3. Sneha Iyer (Payments Integration / Backend — `WAL-103`)
- **Yesterday:** Finished `WAL-103-T1` (mobile-number lookup endpoint) and drafted the validation rules (`WAL-103-T2`) for self-transfer blocking and the ₹10,000 daily cap.
- **Today:** Planned to work on `WAL-103-T3` (`@Transactional` debit/credit service with `@Version` optimistic locking) and run local DB integration tests.
- **Impediment:** **Yes — blocked locally.** Migration v3 in my local PostgreSQL Docker container keeps failing because port `5432` is already bound by an older local Postgres service on my laptop. I spent 25 minutes trying to clear it yesterday evening and can't run the integration tests until it's fixed.

---

## 3. Why This Reads Like a Real Stand-up (Not a Manager Status Report)

- People speak to **teammates**, flag small mismatches (`txnType` vs `transactionType`) before they waste hours, and distinguish **soft risks** (timeout doc clarification) from **hard blockers** (Docker port clash).
- Troubleshooting isn't dragged into the 15-minute meeting—Vikram parks technical debugging for right after the stand-up so the remaining members aren't stuck listening.

---

## 4. Scrum Master Post-Stand-up Actions (Parking Lot — 09:45 AM)

1. **Unblock Sneha immediately (10-minute pairing):** Vikram sets up a quick call between Sneha and Karthik to either stop the conflicting Windows PostgreSQL service or remap Docker to `5433:5432` in `.env.local` and update the README note so nobody else hits it.
2. **Clarify `U-19` error handling:** Vikram pings Meera (PO) and the mock-gateway owner to confirm whether `U-19` should stay `PENDING` (pending reconciliation) vs. `FAILED`. Target answer by **Day 3, 2:00 PM**.
3. **API naming sync:** Divya and Rohan stay 2 minutes after stand-up and standardize on `transactionType` (matches existing DB column name).

---

## 5. Set 1 Impediment Log *(Updated Through Day 4)*

*(Included here to satisfy the Set 1 deliverable "impediment log".)*

| ID | Raised On | Description | Story Impacted | Severity | Owner | Status / Resolution |
| --- | --- | --- | --- | --- | --- | --- |
| `IMP-WAL-01` | Day 3 | Mock UPI gateway documentation does not define retry/status handling for timeout code `U-19`. | `WAL-101` | Medium | Meera Rao (PO) / Vikram Joshi (SM) | **Open (Day 3)** → Resolved Day 3 afternoon: treat `U-19` as `PENDING` with manual status check; never auto-double-credit. |
| `IMP-WAL-02` | Day 3 | Sneha's local Postgres Docker container fails to start due to port `5432` conflict, blocking integration tests. | `WAL-103` | High (local) | Sneha Iyer (with Karthik Nair) | **Resolved Day 3 (10:15 AM):** Local Postgres service stopped and `.env.local` docs updated to mention alternate port `5433`. |
| `IMP-WAL-03` | Day 3 | JSON field mismatch (`txnType` frontend mock vs `transactionType` backend API). | `WAL-102` | Low | Divya Menon & Rohan Deshmukh | **Resolved Day 3 (09:50 AM):** Standardized on `transactionType` in Swagger and UI types. |
| `IMP-WAL-04` | Day 4 | Mid-sprint business request for Refund-to-Wallet (`WAL-111`) disrupts original Sprint 4 plan. | `WAL-105` / `WAL-111` | Medium | Meera Rao (PO) / Vikram Joshi (SM) | **Resolved Day 4:** Handled via formal swap (`WAL-105` out, `WAL-111` in; see [04_MidSprint_Change_and_Reprioritisation.md](file:///c:/Users/vaishali/OneDrive/Desktop/Day4/Set1_WalletSprint/04_MidSprint_Change_and_Reprioritisation.md)). |

