# Task 6: Asynchronous Distributed Stand-up (Two Time Zones) & Comparison

## 1. Team Time Zones & Overlap Window

- **Pune, India — IST (`UTC+5:30`):** Priya, Nikhil, Ananya, Siddharth (+ PO Ritu & SM Arjun)
- **London, UK — GMT (`UTC+0`):** Oliver, Hannah *(5.5 hours behind Pune)*
- **Shared working overlap:** **02:30 PM – 05:30 PM IST** (`09:00 AM – 12:00 PM GMT`)
- **Async stand-up window:** Every member posts in `#skyhop-standup` within the **first 45 minutes of their own workday** using a fixed template (`Yesterday / Today / Blockers / Handoff`).

---

## 2. Simulated Asynchronous Stand-up Thread (Sprint 5 — Day 5)

**Channel:** `#skyhop-standup` (automated bot prompt posted at `08:30 AM IST / 03:00 AM GMT`)

---

**Priya Sharma (IST — Pune)** · `09:12 AM IST` (`03:42 AM GMT`)
- **Yesterday:** Finished `AIR-201` (PNR lookup) code review fixes and merged to `develop`.
- **Today:** Helping wire `AIR-205` PDF template data mapper so Siddharth can test QR generation by afternoon.
- **Blockers:** None.
- **Handoff:** `@Oliver` — updated Flyway script `V14__boarding_pass_token.sql` is merged; please check if staging deploys cleanly when you're online.

**Nikhil Verma (IST — Pune)** · `09:18 AM IST` (`03:48 AM GMT`)
- **Yesterday:** Confirmed PayWing sandbox `HTTP 503` is external (`IMP-AIR-01`). Spun up local WireMock stub for success/declined/timeout flows.
- **Today:** Writing unit & negative-case tests for `AIR-203` seat-upgrade rollback against the WireMock stub.
- **Blockers:** **BLOCKED (external)** — `IMP-AIR-01` PayWing sandbox still returning `503` as of 09:00 AM IST. Cannot run real webhook verification.
- **Handoff:** `@Arjun` — need L2 escalation update before midday so Ritu knows Sprint 5 risk.

**Ananya Rao (IST — Pune)** · `09:24 AM IST` (`03:54 AM GMT`)
- **Yesterday:** Completed `AIR-202` interactive seat-map click & lock UI; handed off `AIR-204` baggage screen screenshots to Figma.
- **Today:** Polishing `AIR-203` upgrade modal spinner/error states using Nikhil's WireMock endpoint.
- **Blockers:** Waiting on `@Hannah`'s quick WCAG contrast check on the `AIR-204` warning checkbox label (not blocking coding today).
- **Handoff:** `@Hannah` — Figma frame link: `figma://skyhop/air-204-v2` (ready for your morning GMT review).

**Siddharth Patil (IST — Pune)** · `09:31 AM IST` (`04:01 AM GMT`)
- **Yesterday:** Executed `AIR-201` negative tests (all green) and caught a seat-map refresh bug on double-tab click in `AIR-202` (logged as minor bug).
- **Today:** Testing `AIR-202` bug fix and verifying `AIR-205` QR codes across Android + iOS cameras.
- **Blockers:** None (nightly PNR wipe `IMP-AIR-02` was fixed by Oliver yesterday — thanks!).
- **Handoff:** `@Priya` — will test `AIR-205` PDF as soon as staging deploy finishes.

---
*(5.5 hours later — London starts work)*
---

**Oliver Bennett (GMT — London)** · `09:08 AM GMT` (`02:38 PM IST`)
- **Yesterday:** Fixed `IMP-AIR-02` (`qa-persist` seed tag) and configured staging WireMock Docker profile.
- **Today:** Reviewing `V14__boarding_pass_token.sql` migration, deploying staging build, and starting `AIR-206` email/SMS retry config check.
- **Blockers:** None.
- **Handoff:** `@Priya @Siddharth` — staging deploy queued now, should be green by `09:35 AM GMT / 03:05 PM IST`.

**Hannah Clarke (GMT — London)** · `09:15 AM GMT` (`02:45 PM IST`)
- **Yesterday:** Completed keyboard-navigation pass on `AIR-202` seat map (`aria-label` added for screen readers).
- **Today:** Checking contrast ratios on `AIR-204` (`@Ananya`'s Figma link) and drafting `AIR-203` accessible error banner text.
- **Blockers:** None.
- **Handoff:** `@Ananya` — left 2 inline contrast comments in Figma (changing helper grey `#9A9A9A` → `#6B7280` passes AA `4.5:1`). Let's hop on a 5-min huddle if needed during overlap!

---

**Arjun Mehta (SM — Overlap Summary)** · `02:55 PM IST` (`09:25 AM GMT`)
- **Quick synthesis:** `AIR-201` Done; `AIR-202`, `AIR-204`, `AIR-205`, `AIR-206` on track. **Only active blocker:** `IMP-AIR-01` (PayWing `503`). I just got a reply from PayWing TAM — they are targeting sandbox recovery by **Day 6 noon IST**.
- **Optional huddle:** Jumping on a quick 10-min call at `03:15 PM IST / 09:45 AM GMT` *only* with Nikhil, Oliver, and Ritu to align on contingency if sandbox slips past Day 6. Everyone else can keep coding!

---

## 3. Asynchronous Stand-up vs. Live Stand-up

| Factor | Written Asynchronous Stand-up | Live Stand-up (In-person / Video) |
| --- | --- | --- |
| **Time-zone fairness** | Everyone posts in normal local hours — nobody joins at 6 AM or 10 PM. | Hard across large gaps; often inconveniences the smaller remote site. |
| **Focus & interruptions** | Developers write once (3–5 min) without breaking deep-work flow. | Fixed calendar slot can interrupt mid-debugging or morning ramp-up. |
| **Written history / searchability** | Permanent thread — easy to check blockers, links, Figma frames, and exact error IDs. | Forgotten unless someone manually takes notes. |
| **Urgency & fast clarification** | **Slower!** A question asked at 9:15 AM IST waits ~5 hrs for London to wake up. | **Instant!** Confusions and dependencies get cleared in 30 seconds. |
| **Human connection & tone** | Can feel transactional; subtle frustration or hesitation is easier to miss in text. | Builds team trust, reads body language/tone, catches hesitant blockers faster. |
| **Risk of ignoring updates** | People sometimes post without actually reading teammates' updates. | Shared 15-min focus makes it easier to hear cross-story dependencies. |
| **Best fit** | Distributed teams across ≥3–4 hr offsets, routine progress updates, sharing links/logs. | Co-located teams, high-stress crunch/outage days, Sprint kickoffs, complex blockers. |

### Practical Recommendation for SkyHop (Hybrid Model)
- **Default:** Written **async stand-up** Mon/Wed/Fri (or daily mornings) with a **mandatory SM summary** and `@mention` handoffs.
- **Targeted live sync:** One short **15-min live stand-up / huddle** twice a week (or during active P1 incidents like `IMP-AIR-01`) inside the `02:30–05:30 PM IST / 09:00–12:00 PM GMT` overlap window. Best of both worlds without time-zone burnout.
