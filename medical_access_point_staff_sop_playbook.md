# Medical Access Point (MAP) — Staff SOP Playbook & Action Checklists

Designed specifically for your lean operating team (**Founder/Provider — Darnelle Faveur, IMG, FNP-BC, ARNP** + **1–2 Admin/Billing Support Staff**) running a **Web Portal + Desktop EHR** across **Telehealth & House-Call Primary Care**.

---

## 1. Daily Operating Rhythm (Lean 2–3 Person Team)

Splitting the day into predictable blocks prevents admin tasks from interrupting patient care and keeps claims moving every 48–72 hours.

| Time Block | Admin / Billing Support | Founder / Clinical Provider (ARNP) |
| :--- | :--- | :--- |
| **8:00 – 9:30 AM** | • Check overnight web requests & voicemails<br>• Run **48-hr Eligibility Checks** for appointments 2 days out<br>• Send **24-hr Confirmations** (video links / gate codes) | • Review today's route cluster (House-Calls) & Telehealth queue<br>• Check urgent lab/imaging results & critical messages |
| **9:30 AM – 3:30 PM** | • Answer incoming calls, schedule & send digital intake<br>• **Sync Web Portal → Desktop EHR** as intake returns<br>• Post daily ERAs/EOBs & work clearinghouse rejections (`<48 hrs`) | • Patient Visits (House-Calls & Telehealth)<br>• Real-time charting, e-Rx, lab/diagnostic orders & booking follow-ups |
| **3:30 – 5:30 PM** | • **Scrub & Submit Clean Claims** for locked charts (`<72 hrs`)<br>• Reconcile MAP Business Account deposits<br>• Send differentiated patient bills & work unpaid follow-ups | • **Lock remaining encounters** (Target: 100% locked within 24–48 hrs)<br>• Sign off pending lab/diagnostic results & referrals |
| **Fridays (15 Min)** | • Pull 5-metric KPI snapshot & Open Lab/Referral list | • Quick **Founder KPI Huddle** (review denials, A/R aging, next week's schedule) |

---

## 2. Step-by-Step Staff SOP Checklists (OneNote-Ready)

### Phase 1: Acquisition, Triage & Scheduling *(Owner: Admin)*
- [ ] **`P0` Step 1 — Patient Call / Web Request:**
  - Screen immediately for red-flag emergencies (chest pain, shortness of breath, stroke symptoms → *"Please hang up and dial 911 immediately"*).
  - Identify visit type: **Telehealth** *(confirm patient is physically located in `FL, GA, TX, MD, ME, MA, or NJ`)* OR **House-Call** *(confirm Palm Beach County address & cluster by city: Boynton Beach, Delray, Boca Raton, Lake Worth, West Palm Beach)*.
- [ ] **`P1` Step 2 — Search Desktop EHR First *(Before Creating Any Record!)*:**
  - Search by **Last Name + Date of Birth** in Desktop EHR to prevent duplicate charts.
  - If returning patient: verify address, phone, pharmacy, and whether insurance changed.
- [ ] **`P1` Step 2a — Approve / Reschedule Time Slot & Confirm Call:**
  - Check provider calendar & travel buffer (`30–45 min` between house calls unless clustered).
  - Call patient to lock in exact time window (or offer next best slot if denied).
- [ ] **`P1` Step 2b — Send / Text Digital Intake & Consents (Within 1 Hr):**
  - Text/email intake link: Demographics, Medical History, HIPAA Notice, Telehealth/Home Consent, Financial/Self-Pay Policy, and **Photo ID + Insurance Card (Front & Back)** upload.

---

### Phase 2: Registration, Eligibility & Financial Clearance *(Owner: Admin)*

> [!IMPORTANT]
> **Bottleneck Buster #1 — Web Portal (`3a`) ↔ Desktop EHR (`3b`) Zero-Duplicate Rule**
> 1. **Desktop EHR is the ONLY Master Record** for clinical notes, orders, and billing.
> 2. **Web Portal is the Front Door ONLY** (scheduling + initial intake capture).
> 3. **One-Time Transfer Trigger:** The moment intake forms arrive (`2b`), Admin transfers demographics + insurance into Desktop EHR (`3b`) ONCE, double-checks DOB/Member ID/Spelling, and immediately types **`SYNCED-DESKTOP [Initials] [Date]`** in the Web Portal note so it is never re-entered or missed.
> 4. **Zero Double Clinical Entry:** Never re-type visit notes, meds, or billing data back into the Web Portal.

- [ ] **`P1` Step 3a / 3b — Create & Sync Master Patient Record (Within 24 Hrs):**
  - Transfer Web Portal intake into Desktop EHR, attach ID & Insurance Card images, and mark `SYNCED ✓` in Web Portal.
- [ ] **`P0` Step 5 — Check Insurance Eligibility & Benefits (48–72 Hrs Pre-Visit):**
  - Run eligibility check for **Medicare, Medicaid, or Commercial**.
  - Record in Desktop EHR Billing Alert box: `Active Status`, `Copay $`, `Deductible Remaining $`, `Coinsurance %`, `PCP Assignment Required? (Y/N)`, and `Home/Telehealth Covered? (Y/N)`.
- [ ] **`P0` Step 6a / 6b — Financial Clearance & Upfront Payment Advisory (24–48 Hrs Pre-Visit):**
  - **If Insured:** Confirm expected copay/deductible with patient before visit day.
  - **If Uninsured / Self-Pay (Bottleneck Buster #2):** Send self-pay fee schedule + **Good Faith Estimate**, explain payment options (card/Zelle/cash/portal), and collect payment or signed payment agreement **before** the visit begins.
- [ ] **`P1` Step 6c — 24-Hour Confirmation & Logistics Prep:**
  - **Telehealth:** Send HIPAA video link + 1-line tech tip (*"Click link 5 mins early on Wi-Fi with camera & mic enabled"*).
  - **House-Call:** Confirm street address, gate/building code, parking, pets secured, and whether a family caregiver will be present.

#### Ready-to-Use SMS / Phone Script (Uninsured / Self-Pay Advisory)
> *"Hi [Name], this is [Staff] with Medical Access Point confirming your [Telehealth / House-Call] visit on [Date] at [Time]. Since this is a self-pay visit, your total visit fee is \$[Amount] (covering your comprehensive exam with Darnelle Faveur, ARNP). Any optional labs or diagnostics are always reviewed with you first before ordering. You can pay securely online here: [Link], or at check-in. Reply YES to confirm!"*

---

### Phase 3: Visit Day & Clinical Care *(Owner: Provider / ARNP + Admin Support)*
- [ ] **`P0` Step 7 — Visit Day Check-In & Encounter Creation:**
  - Verify **Name + DOB**, verify signed consents on file, confirm upfront copay/self-pay collected, open EHR Encounter.
- [ ] **`P0` Step 8 — Charting & Coding (Lock Within 24–48 Hrs):**
  - Complete SOAP note, verify medical necessity, assign accurate **ICD-10**, **CPT/E&M**, and **Place of Service (POS)** code:
    - **House-Call Primary Care:** `POS 12` (Home) + Home Visit CPT (`99341–99345` New / `99347–99350` Established)
    - **Telehealth (Patient at Home):** `POS 10` (or `POS 02` per payer rule) + Modifier `95` (or `GT` if required by Medicaid plan)
- [ ] **`P0` Step 8a — Prescriptions (e-Rx — Same Day):**
  - Transmit e-Rx to verified pharmacy; flag any Prior Authorization needed directly to Admin task queue.
- [ ] **`P0` Step 8b — Labs & Mobile Diagnostics *(Bottleneck Buster #3 — Closed-Loop Tracker)*:**
  - Log every ordered lab draw, EKG, portable X-ray, ultrasound, or wound culture on the **Pending Orders Tracker** (see table below).
  - An order is **NOT closed** until: *(1) Result received → (2) Provider reviewed & signed → (3) Patient notified & follow-up documented*.
- [ ] **`P1` Step 8c — Other Particulars & Continuity (Within 48 Hrs):**
  - Submit specialist referrals, DME orders, home health/wound care orders, post-hospital medication reconciliation, and **book the next follow-up visit before ending the encounter**.

#### Closed-Loop Orders & Referrals Tracker (Copy into Excel / OneNote / Sheet)
| Date Ordered | Patient Name | Order Type (Lab / EKG / X-Ray / Referral / DME) | Vendor / Lab | Expected Return Date | Result Received? | Provider Signed? | Patient Notified? | Status |
| :--- | :--- | :--- | :--- | :--- | :---: | :---: | :---: | :---: |
| *Example* | *J. Doe* | *CBC / A1C Mobile Draw* | *Quest Mobile* | *12/15/2026* | `[ ]` | `[ ]` | `[ ]` | *Pending* |

---

### Phase 4: Revenue Cycle, Claims & Collections *(Owner: Admin / Billing)*

> [!TIP]
> **Bottleneck Buster #4 — The 48/72-Hour Revenue Rule & Pre-Claim Scrub Checklist**
> Every day a chart sits unlocked delays cash by 1–2 weeks. Lock charts within **48 hrs** → scrub & submit claims within **72 hrs** → fix rejections within **48 hrs**.

- [ ] **`P0` Step 9 — Scrub & Submit Claims to Clearinghouse (Within 48–72 Hrs of Visit):**
  - **Pre-Submission 6-Point Scrub Check:**
    1. Exact patient name & DOB match insurance card?
    2. Active Member ID & Payer ID verified from Step 5?
    3. Rendering Provider NPI + Billing Taxonomy correct?
    4. Correct **POS code (`12` Home vs `10`/`02` Telehealth)** & **Modifier (`95`/`GT`/`25`)**?
    5. Every CPT code linked to a supporting ICD-10 diagnosis pointer?
    6. Visit note signed/locked by Provider?
- [ ] **`P0` Step 10 — Post ERA/EOBs & Deposit Funds to MAP Business Account:**
  - Post Electronic Remittance Advice (ERA) / paper EOB line-by-line against encounters.
  - Reconcile bank deposits (EFT, checks, patient card payments) to the **MAP Business Account** weekly so every dollar ties to a patient encounter.
- [ ] **`P0` Step 11 — Payment Issue & Denial Management:**
  - **Clearinghouse Rejections (Fix `< 48 hrs`):** Correct missing info/ID/modifier and resubmit immediately.
  - **Payer Denials (Appeal `< 7 days`):** Categorize root cause (`Eligibility`, `Coding/POS`, `Prior Auth`, `Medical Necessity`), attach signed chart note if needed, and track **timely filing deadlines**.
  - Review **A/R Aging Buckets** every Friday: `0–30 days` (normal), `31–60 days` (follow up), `61–90 days` (escalate/call payer), `90+ days` (urgent founder review).
- [ ] **`P1` Step 12 — Send Differentiated Patient Bills (Within 5 Days of EOB):**
  - Clearly label patient statement type: **Copay / Deductible / Coinsurance** (after insurance paid) vs. **Self-Pay Balance**.
  - Include a **1-click online payment link + QR code** on every statement/text.
- [ ] **`P2` Step 12A — Collections & Payment Plans (30 / 60 / 90-Day Cadence):**
  - **Day 1:** Send digital +/or mailed statement with payment link.
  - **Day 30:** Friendly SMS/email reminder + offer split payment plan.
  - **Day 60:** Personal courtesy phone call from Admin to resolve barriers or set autopay.
  - **Day 90:** Final written notice (15-day window) → escalate per written MAP collections or compassionate write-off policy.
- [ ] **`P1` Step 12B — Other Billing Challenges & Disputes (Resolve `< 5 Business Days`):**
  - Process retroactive Medicaid/Medicare updates, bill secondary insurance, or document approved hardship discounts with Founder sign-off.

---

### Phase 5: Miscellaneous & Weekly Founder KPI Scorecard

- [ ] **Weekly Preventive Recall:** Contact patients due for annual wellness exams, chronic disease check-ins (diabetes/hypertension), or 7-day post-hospital follow-ups.
- [ ] **Weekly Mobile Kit Restock:** Check house-call bag, EKG electrodes, phlebotomy tubes, wound care supplies, IV hydration kits, and tablet chargers.
- [ ] **Monthly Compliance Check:** Track multi-state NP license renewals (`FL, GA, TX, MD, ME, MA, NJ`), DEA, malpractice, and HIPAA access logs.

#### Friday 15-Minute Founder KPI Scorecard
| Metric | Healthy Target | Action Trigger |
| :--- | :---: | :--- |
| **Chart Lock Time** | `< 48 hours` | If >48 hrs, block 30 mins daily before closing for chart sign-off |
| **Clean Claim Rate (First-Pass)** | `> 95%` | If <95%, review top 2 denial reasons & update Step 9 scrub list |
| **Days in A/R** | `< 35 days` | If >40 days, audit 31–60 day unpaid claims immediately |
| **No-Show / Late Cancel Rate** | `< 10%` | If >10%, tighten Step 6c 24-hr SMS + confirmation call |
| **Open Labs / Diagnostics > 7 Days** | `0 overdue` | Call lab/imaging vendor immediately & update patient |
