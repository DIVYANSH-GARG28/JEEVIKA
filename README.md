<div align="center">

<img src="frontend/website/public/assets/logo-jeevika.png" alt="JEEVIKA (जीविका) Logo" width="120" />

<h1>JEEVIKA (जीविका)</h1>
<h3>Care Stays Connected.</h3>

<p>
  <strong>Algorithms Decide. AI Translates. Humans Authorize. Decisions Stay Accountable.</strong>
</p>

<p>
  A connected healthcare operations prototype for multilingual intake, outpatient and inpatient care, pharmacy, hospital administration, and follow-up at home.
</p>

<img src="docs/images/banner-jeevika.png" alt="JEEVIKA — Connected Clinical Care, Built to Endure" width="100%" />

<sub>Banner artwork and its embedded test count are from the <a href="https://github.com/Divyanshgupta2580/JEEVIKA">reference project</a>. This repository’s results are in <a href="#performance-and-verification">Engineering verification</a>.</sub>

<br />

[![Showcase](https://img.shields.io/badge/Showcase-jeevika--beta.vercel.app-0F766E?logo=vercel&logoColor=white)](https://jeevika-beta.vercel.app/)
[![CI status](https://github.com/DIVYANSH-GARG28/JEEVIKA/actions/workflows/ci.yml/badge.svg)](https://github.com/DIVYANSH-GARG28/JEEVIKA/actions/workflows/ci.yml)
[![Cloudflare](https://img.shields.io/badge/Cloudflare-Workers_%2B_D1-F38020?logo=cloudflare&logoColor=white)](backend/wrangler.jsonc)
[![TypeScript Strict](https://img.shields.io/badge/TypeScript-7.0_Strict-3178C6?logo=typescript&logoColor=white)](tsconfig.json)
[![React 18](https://img.shields.io/badge/Web-React_18-149ECA?logo=react&logoColor=white)](frontend/website/package.json)
[![Flutter](https://img.shields.io/badge/Mobile-Flutter-02569B?logo=flutter&logoColor=white)](frontend/app/pubspec.yaml)
[![Hono API](https://img.shields.io/badge/API-Hono_4.13-E36002?logo=hono&logoColor=white)](backend/package.json)

[Showcase](https://jeevika-beta.vercel.app/) · [The Problem](#the-healthcare-problem) · [Product Overview](#product-overview) · [Visual Walkthrough](#visual-walkthrough) · [Algorithms](#mathematical-engineering) · [AI Governance](#ai-governance) · [Tech Stack](#technology-stack) · [Architecture](#system-architecture) · [Security](#security-and-privacy) · [Verification](#performance-and-verification) · [Run Locally](#local-setup)

[Patient Journey](#connected-patient-journey) · [Repository](#repository-structure) · [Release Status](#deployment-status) · [Roadmap](#roadmap) · [Contributors](#contributors-and-project-information)

<br />

<img src="docs/images/continuity-loop.svg" alt="Illustration of the care journey from intake to recovery and review" width="100%" />

</div>

> [!IMPORTANT]
> **Synthetic-data engineering prototype.** Use fictional patient and facility data. Keep real records and identifiable health information out of the demo. Clinicians and pharmacists retain responsibility for care and dispensing decisions. CBC scores and model-generated drafts are research or demonstration outputs with no clinical clearance. See the [product requirements](docs/PRD.md) and [release blockers](docs/production-audit/12_RELEASE_BLOCKERS.md).

---

## The healthcare problem

A care episode can span a kiosk, consultation room, ward, dispensary, and home. Each handoff changes who needs the information and how they use it.

| Handoff | Where continuity breaks | What JEEVIKA demonstrates |
| --- | --- | --- |
| Intake → clinician | Patients describe concerns in different languages, and urgency can get lost in unstructured notes. | Multilingual intake, structured encounter capture, queue tokens, and a deterministic danger screen. |
| Clinician → pharmacy | The prescribing team and pharmacy work from different views of stock, expiry, and the intended course. | A structured prescription, a constrained allocation plan, and a pharmacist-facing batch workflow. |
| Ward or pharmacy → home | The patient needs to understand the care plan after leaving the facility. | Patient-facing prescription guidance and mobile wellness modules, with supporting follow-up APIs. |
| Home → care team | Sporadic readings and refill needs are hard to review across visits. | An auditable trend trace, a refill-demand distribution, and a nurse queue endpoint. |

---

## Product overview

The React website covers public intake and the ERP workspaces. The Flutter app contains patient sign-in and wellness screens. A Hono backend serves the platform APIs under `/api/v1`. Shared TypeScript contracts and deterministic engines support the workflows alongside older demo and compatibility paths.

### Value across healthcare roles

| Role | Workflows in this repository |
| --- | --- |
| Patient | Language selection and intake kiosk on the website. Sign-in, onboarding, medicine reminders, HER, and Vitalis in Flutter. |
| Clinician | OPD queue and encounter documentation, emergency triage, AYUSH support, and a separate research-only CBC explorer. |
| Nurse | IPD admissions and ward views on the website. Nurse triage in Flutter and a separate follow-up queue endpoint. |
| Pharmacist | POS, batch inventory, procurement, stock allocation, and medicine-affordability review. |
| Administrator | Hospital command center, equipment, shifts, billing, and CA Financial Suite. |
| Engineering and governance | Typed contracts, deterministic test fixtures, tenant-scoped data access in supported paths, and provider telemetry with explicit demo boundaries. |

### Connected patient journey

The first four handoffs are represented in the website workflows. The dotted steps show how the patient app and follow-up APIs fit the product model. A fully connected rollout still requires the integration work listed in the roadmap.

```mermaid
sequenceDiagram
    actor Patient
    participant Intake as Multilingual kiosk
    participant Clinic as Clinical team
    participant Pharmacy as Pharmacy
    participant Home as Home follow-up
    participant Nurse as Nurse queue
    Patient->>Intake: Select a language and start intake
    Intake->>Clinic: Capture the encounter and issue a queue token
    Clinic->>Clinic: Review the encounter and authorize care
    Clinic->>Pharmacy: Handoff a structured prescription
    Pharmacy->>Patient: Review batches and dispense
    Patient-->>Home: Submit follow-up readings
    Home-->>Nurse: Surface follow-up signals for review
```

---

<a id="visual-walkthrough"></a>

## Complete visual product walkthrough

The gallery uses the target repository's screens with demonstration data. New desktop captures use 1440 × 900 and mobile web captures use 390 × 844. Each image opens at its original resolution. Previous captures and Flutter Web views are labelled where used. The [public Vercel showcase](https://jeevika-beta.vercel.app/) is a separate build.

### Public entry and onboarding

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-landing.png"><img src="docs/screenshots/readme-landing.png" alt="Public landing page" width="100%" /></a><br />
      <strong>Public landing page</strong><br />
      <sub>Entry points for intake, clinical operations, pharmacy, and care at home.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-kiosk.png"><img src="docs/screenshots/readme-kiosk.png" alt="Multilingual kiosk" width="100%" /></a><br />
      <strong>Multilingual kiosk</strong><br />
      <sub>Language selection and a separate emergency access path.</sub>
    </td>
  </tr>
</table>

<details>
<summary><strong>Startup and kiosk token receipt</strong></summary>

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-startup.png"><img src="docs/screenshots/readme-startup.png" alt="Startup loading screen" width="100%" /></a><br />
      <strong>Startup loading screen</strong><br />
      <sub>Enhanced splash from the local loading-screen patch.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-triage-token.png"><img src="docs/screenshots/readme-triage-token.png" alt="Synthetic OPD token receipt" width="100%" /></a><br />
      <strong>Synthetic OPD token receipt</strong><br />
      <sub>Token issued by local SQLite API. The QR panel displays an illustration.</sub>
    </td>
  </tr>
</table>

</details>

<details>
<summary><strong>Patient authentication in Flutter Web</strong></summary>

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-flutter-login.png"><img src="docs/screenshots/readme-flutter-login.png" alt="Patient sign-in" width="260" /></a><br />
      <strong>Patient sign-in</strong><br />
      <sub>Flutter Web sign-in screen with its bundled demo persona.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-flutter-signup.png"><img src="docs/screenshots/readme-flutter-signup.png" alt="Patient registration" width="260" /></a><br />
      <strong>Patient registration</strong><br />
      <sub>Flutter Web client form shown before submission.</sub>
    </td>
  </tr>
</table>

</details>

### Clinical operations

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-doctor-opd.png"><img src="docs/screenshots/readme-doctor-opd.png" alt="Doctor OPD cockpit" width="100%" /></a><br />
      <strong>Doctor OPD cockpit</strong><br />
      <sub>Consultation workspace, waiting queue, and research explorer entry.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-emergency.png"><img src="docs/screenshots/readme-emergency.png" alt="Casualty and emergency triage" width="100%" /></a><br />
      <strong>Casualty and emergency triage</strong><br />
      <sub>STAT arrival board and fixture resuscitation bays.</sub>
    </td>
  </tr>
</table>

<details>
<summary><strong>IPD, notifications, AYUSH, and CBC Research Explorer</strong></summary>

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-ipd.png"><img src="docs/screenshots/readme-ipd.png" alt="Inpatient ward" width="100%" /></a><br />
      <strong>Inpatient ward</strong><br />
      <sub>Admission queue and ward overview using the demo dataset.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-alerts.png"><img src="docs/screenshots/readme-alerts.png" alt="Notifications console" width="100%" /></a><br />
      <strong>Notifications console</strong><br />
      <sub>Inventory and operational alerts in the hospital workspace.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-ayush.png"><img src="docs/screenshots/readme-ayush.png" alt="AYUSH clinical support" width="100%" /></a><br />
      <strong>AYUSH clinical support</strong><br />
      <sub>Case-taking and assessment panels for illustrative patients.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-cbc.png"><img src="docs/screenshots/readme-cbc.png" alt="CBC Research Explorer" width="100%" /></a><br />
      <strong>CBC Research Explorer</strong><br />
      <sub>Five sample inputs in the device-local research form.</sub>
    </td>
  </tr>
</table>

</details>

### Pharmacy and administration

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-pharmacy-pos.png"><img src="docs/screenshots/readme-pharmacy-pos.png" alt="Pharmacy POS" width="100%" /></a><br />
      <strong>Pharmacy POS</strong><br />
      <sub>Dispensing workspace and catalog.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-inventory.png"><img src="docs/screenshots/readme-inventory.png" alt="Medicine inventory" width="100%" /></a><br />
      <strong>Medicine inventory</strong><br />
      <sub>Stock and expiry surfaces for FEFO workflows.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-procurement.png"><img src="docs/screenshots/readme-procurement.png" alt="Procurement" width="100%" /></a><br />
      <strong>Procurement</strong><br />
      <sub>Purchase-order workspace in the hospital demo.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-finance.png"><img src="docs/screenshots/readme-finance.png" alt="CA Financial Suite" width="100%" /></a><br />
      <strong>CA Financial Suite</strong><br />
      <sub>Finance summary and expense breakdown.</sub>
    </td>
  </tr>
</table>

<details>
<summary><strong>Hospital command center, shifts, equipment, and billing</strong></summary>

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-command-center.png"><img src="docs/screenshots/readme-command-center.png" alt="Hospital command center" width="100%" /></a><br />
      <strong>Hospital command center</strong><br />
      <sub>Multi-clinic fleet and operations overview.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-staff.png"><img src="docs/screenshots/readme-staff.png" alt="Staff management" width="100%" /></a><br />
      <strong>Staff management</strong><br />
      <sub>Shift scheduling across the demo clinics.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-equipment.png"><img src="docs/screenshots/readme-equipment.png" alt="Equipment management" width="100%" /></a><br />
      <strong>Equipment management</strong><br />
      <sub>Equipment listing and administration workspace.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-billing.png"><img src="docs/screenshots/readme-billing.png" alt="Subscription and billing" width="100%" /></a><br />
      <strong>Subscription and billing</strong><br />
      <sub>Local plan and billing views.</sub>
    </td>
  </tr>
</table>

</details>

### Patient recovery and nursing

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-flutter-her.png"><img src="docs/screenshots/readme-flutter-her.png" alt="HER wellness" width="260" /></a><br />
      <strong>HER wellness</strong><br />
      <sub>Flutter Web cycle and symptom tools in the demo profile.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-flutter-vitalis.png"><img src="docs/screenshots/readme-flutter-vitalis.png" alt="Vitalis healthspan" width="260" /></a><br />
      <strong>Vitalis healthspan</strong><br />
      <sub>Flutter Web dashboard with missing-data coverage and demo activity displays.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-flutter-nurse.png"><img src="docs/screenshots/readme-flutter-nurse.png" alt="Nurse and triage workspace" width="260" /></a><br />
      <strong>Nurse and triage workspace</strong><br />
      <sub>Flutter view of the triage and ward workflow. Follow-up outreach uses a separate API.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/design/previews/patient-390.png"><img src="docs/design/previews/patient-390.png" alt="Mobile recovery portal preview" width="260" /></a><br />
      <strong>Mobile recovery portal preview</strong><br />
      <sub>Earlier checked-in patient portal design build.</sub>
    </td>
  </tr>
</table>

<details>
<summary><strong>Archived desktop recovery and Patient Thread preview</strong></summary>

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <a href="docs/design/previews/patient-1440.png"><img src="docs/design/previews/patient-1440.png" alt="Recovery portal and Patient Thread preview" width="100%" /></a><br />
      <strong>Recovery portal and Patient Thread preview</strong><br />
      <sub>Earlier local design build showing the patient home and timeline. The current ERP entry point does not expose this route.</sub>
    </td>
    <td width="50%" valign="top">
    </td>
  </tr>
</table>

</details>

### AI integrations

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-prune.png"><img src="docs/screenshots/readme-prune.png" alt="PRUNE AI Gateway" width="100%" /></a><br />
      <strong>PRUNE AI Gateway</strong><br />
      <sub>Demo console with seeded counters.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-maritime.png"><img src="docs/screenshots/readme-maritime.png" alt="MARITIME Swarm Mesh" width="100%" /></a><br />
      <strong>MARITIME Swarm Mesh</strong><br />
      <sub>Local agent simulation. The UI displays demonstration latency and cloud labels.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-covexcode.png"><img src="docs/screenshots/readme-covexcode.png" alt="Covexcode Clinical Copilot" width="100%" /></a><br />
      <strong>Covexcode Clinical Copilot</strong><br />
      <sub>Feature console captured with provider traffic blocked.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/09_doctor_covexcode_opd.png"><img src="docs/screenshots/09_doctor_covexcode_opd.png" alt="Covexcode in the OPD cockpit" width="100%" /></a><br />
      <strong>Covexcode in the OPD cockpit</strong><br />
      <sub>Earlier demo capture of the assessment panel and a sample response.</sub>
    </td>
  </tr>
</table>

<details>
<summary><strong>Multilingual scribe</strong></summary>

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-covex-scribe.png"><img src="docs/screenshots/readme-covex-scribe.png" alt="Kiosk speech and text intake" width="100%" /></a><br />
      <strong>Kiosk speech and text intake</strong><br />
      <sub>Current input screen reached using the synthetic kiosk persona.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/10_kiosk_covexcode_scribe.png"><img src="docs/screenshots/10_kiosk_covexcode_scribe.png" alt="Covexcode multilingual scribe" width="100%" /></a><br />
      <strong>Covexcode multilingual scribe</strong><br />
      <sub>Earlier demo capture showing the language and translation panels with sample text.</sub>
    </td>
  </tr>
</table>

</details>

### Responsive and native views

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-mobile-landing.png"><img src="docs/screenshots/readme-mobile-landing.png" alt="Mobile landing" width="260" /></a><br />
      <strong>Mobile landing</strong><br />
      <sub>Public website at 390 × 844.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots/readme-mobile-doctor.png"><img src="docs/screenshots/readme-mobile-doctor.png" alt="Mobile clinician workspace" width="260" /></a><br />
      <strong>Mobile clinician workspace</strong><br />
      <sub>OPD cockpit at 390 × 844.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="docs/images/android-home.png"><img src="docs/images/android-home.png" alt="Android patient home" width="260" /></a><br />
      <strong>Android patient home</strong><br />
      <sub>Checked-in Android screenshot from an earlier run.</sub>
    </td>
    <td width="50%" valign="top">
      <a href="docs/images/android-vitalis.png"><img src="docs/images/android-vitalis.png" alt="Android Vitalis" width="260" /></a><br />
      <strong>Android Vitalis</strong><br />
      <sub>Checked-in Android screenshot from an earlier run.</sub>
    </td>
  </tr>
</table>

### Screens with limited evidence

| Requested screen | Evidence in the target checkout |
| --- | --- |
| Staff sign-in and organization registration | The ERP login and registration routes redirect into the demo workspace. The Flutter gallery shows patient sign-in and signup. |
| QR triage token | The kiosk issues a local token. The QR-like graphic is static and its WhatsApp action is a UI demonstration. |
| Nurse Call Queue | A follow-up queue API exists. The Flutter screenshot shows nurse triage, and a separate outreach console was unavailable. |
| Patient Thread, recovery, and Drift Radar | The archived preview shows the patient home and thread. The current root web routes redirect to the ERP kiosk. Drift Radar was verified in the engine and home API, with no current standalone web capture. |
| Native mobile | The gallery reuses archived Android images. Fresh mobile captures use Chromium and Flutter Web. |

---

## Mathematical engineering

The four engines below are deterministic functions in [packages/engine/index.ts](packages/engine/index.ts). Zod validates their inputs through [packages/shared/contracts.ts](packages/shared/contracts.ts). The equations describe the checked-in implementation and its synthetic configuration.

| Engine | Accepted input | Returned output | Implementation boundary |
| --- | --- | --- | --- |
| [Triage Sentinel](docs/algorithms/sentinel.md) | Partial map of seven closed-set symptoms to `yes`, `no`, or `unsure`. | Emergency or clinician-review tier, next question, four illustrative class weights, and decision trace. | An affirmative danger screen overrides question selection. Priors and likelihoods are synthetic, and the weights lack diagnostic calibration. |
| [Rx-to-Shelf](docs/algorithms/rx-to-shelf.md) | One structured prescription, up to 200 batches, exact recorded allergies, home clinic, and per-clinic transfer cost. | Up to three ranked complete-course allocations with integer-paise costs, rejected batches, or an allergy block. | Exact salt, strength, and form. The demo requires a 14-day post-course expiry buffer and uses at most two clinics. Pharmacist confirmation remains required. |
| [Drift Radar](docs/algorithms/drift-radar.md) | One to 365 day/value readings within the systolic BP schema bounds. | Median baseline, robust scale, learning flag, and a trace of CUSUM and absolute flags. | Same-day values are averaged. The model covers upward drift in one measurement channel and leaves missing days unimputed. |
| [ThreadPulse](docs/algorithms/threadpulse.md) | Up to 500 refill probabilities, nonnegative integer stock, and a service quantile from 0.5 to 0.999. | Demand probability mass, mean demand, stockout probability, order-up-to target, and suggested reorder quantity. | Assumes independent one-unit refills. Input probabilities are supplied, and the recommendation requires a manager's review. |

### Decision rules

- **Triage Sentinel.** Log weights follow $\ell_c=\log p(c)+\sum_i\log p(a_i\mid c)$. The engine subtracts the largest log weight before normalization. Unsure answers contribute zero. After the mandatory screens, an unanswered question is ranked by $IG(q)=H(C)-\sum_{a\in\{yes,no\}}p(a)H(C\mid a)$.
- **Rx-to-Shelf.** The planner compares feasible source sets using $\sum_b p_bx_b+t\sum_k y_k$, where $x_b$ is allocated stock, $p_b$ is unit price, and $y_k$ marks a used non-home clinic. Each plan fills the prescribed quantity under integer stock caps. Within a candidate subset, batches are ordered by cost, then expiry and stable ID. The separate [dispensing planner](packages/engine/dispensing.ts) implements expiry-first lot selection.
- **Drift Radar.** The first seven observed days set median $m$ and scale $s=\max(3,1.4826\,\mathrm{MAD})$. Later samples update $C_t=\max(0,C_{t-1}+(x_t-m)/s-0.5)$. A gap over three days resets the accumulator. The synthetic configuration flags $C_t\ge5$ and checks the independent absolute threshold throughout the trace.
- **ThreadPulse.** For $N=\sum_i X_i$ and independent $X_i\sim\mathrm{Bernoulli}(p_i)$, convolve the mass function with $[1-p_i,p_i]$ for each patient. The smallest qualifying CDF quantile $q$ yields $\max(0,q-\mathrm{stock})$, and the mass above stock gives the stockout probability.

[HER rules](packages/engine/her), [Vitalis scoring](packages/engine/vitalis), and the [CBC model](packages/engine/cbc/inference.ts) are separate modules. CBC uses a frozen research model with reviewed input units and a same-origin browser OCR workflow for compatible reports. See the [CBC runbook](docs/CBC_RUNBOOK.md) for input handling, consent, and provenance.

---

<a id="ai-governance"></a>

## AI governance, clinical agents, and feature status

| Feature | What the code does | Status and limits |
| --- | --- | --- |
| [PRUNE AI Gateway](backend/src/modules/prune/index.ts) | Applies prompt-pattern filtering and Aadhaar/phone-pattern scrubbing, checks a local normalized-prompt cache, then routes misses to the configured Prune-compatible endpoint. Keeps recent request telemetry and receipts in memory. | Gateway code and fallback text are implemented. Dashboard counters mix seeded baselines with session activity. Pattern scrubbing has limited coverage, and live-provider results and savings were outside verification. |
| [MARITIME Swarm Mesh](backend/src/modules/maritime/index.ts) | Dispatches named tasks for herb–drug checks, vernacular intake summaries, and pharmacy stock or generic review. Provides per-agent and mesh endpoints with a bounded execution log. | Local simulation. Seeded or generated latency, token counts, and cloud-status labels are demonstration telemetry. The handlers do not establish remote orchestration. |
| [Covexcode / DeepSeek-V4](backend/src/modules/covexcode/index.ts) | Resolves per-feature provider configuration. The chat and structured OPD consult routes call a compatible model endpoint when available. The integration also includes intake, Rx audit, emergency, diagnostics, and headquarters features. | Provider routing is implemented. Responses can come from curated content, deterministic handling, or generated fallback templates after errors or throttling. Live responses were outside verification. |
| [CBC Research](docs/CBC_RUNBOOK.md) | Separates browser extraction, reviewed measurements, and frozen-model inference. | Research only. Hosted retention and clinical validation remain separate work. |
| [ABHA, billing, and recovery](docs/production-audit/03_FEATURE_VERIFICATION_MATRIX.md) | Contains sandbox or compatibility flows, patient authentication APIs, and billing code. | Screens and handlers vary by client. External identity, payments, and sustained clinical operations need independent verification. |

Covexcode's active entry points include the OPD console and guidelines, [multilingual intake](backend/src/modules/intake/routes.ts), [Rx audit and headquarters forecasting](backend/src/modules/ops/routes.ts), and [document analysis](backend/src/index.ts). Feature-specific code and transport availability are separate. Use the result's source and fallback indicators when interpreting it.

---

## Technology stack

| Layer | Technology in the target checkout | Source |
| --- | --- | --- |
| ERP web | React 18, React Router 7, Tailwind CSS 3, and the website's Vite 5 toolchain. | [Website manifest](frontend/website/package.json) |
| Root web and integration | Node.js ≥22.13, TypeScript 7, Vite 8, and shared landing markup. The root integration command resolves the root Vite version. | [Root manifest](package.json) · [Integration Vite config](frontend/website/vite.config.ts) |
| Mobile | Flutter and Dart with Riverpod and GoRouter. An Expo client also lives under `apps/mobile`. | [Flutter manifest](frontend/app/pubspec.yaml) · [Expo manifest](apps/mobile/package.json) |
| API and contracts | Hono 4.13.13, Zod 4.6.7, shared schemas, and FHIR R4-aligned exports. | [Backend manifest](backend/package.json) · [Contracts](packages/shared/contracts.ts) |
| Storage and edge | Cloudflare Workers and D1 bindings, SQLite WAL for the local integration server, and an optional Neon adapter whose live connection remains unverified. | [Worker configuration](wrangler.jsonc) · [Local SQLite](backend/local/database.ts) · [Neon adapter](backend/src/db/neon.ts) |
| Engineering | Vitest, Jest, Playwright, Biome, Flutter tests, and GitHub Actions. | [CI workflow](.github/workflows/ci.yml) · [Browser configuration](playwright.integration.config.ts) |

---

## System architecture

### Application and data paths

```mermaid
flowchart TB
    Web["React ERP and browser kiosk"] --> API["Hono API /api/v1"]
    Flutter["Flutter patient and staff views"] --> API
    API --> Typed["Shared Zod contracts and FHIR exports"]
    API --> Math["Deterministic TypeScript engines"]
    API --> Clinical["Intake, ops, CBC and home route modules"]
    Clinical --> SQLite[("Local SQLite or bound D1")]
    Clinical --> Memory["Demo fixtures and process-local state"]
    API --> Gateways["PRUNE, MARITIME and Covexcode endpoints"]
    Neon["Optional Neon adapter"] -.-> PostgreSQL[("PostgreSQL schema")]
```

### Decision engines and AI governance

```mermaid
flowchart LR
    Input["Structured encounter, stock or readings"] --> Validation["Zod validation"]
    Validation --> Rules["Sentinel, Rx-to-Shelf, Drift Radar or ThreadPulse"]
    Rules --> Review["Clinician, pharmacist or manager review"]
    Prompt["Optional text and language assistance"] --> Prune["PRUNE pattern checks and cache"]
    Prune --> PruneProvider["Configured provider or local fallback"]
    Prompt --> Covex["Covexcode feature route"]
    Covex --> CovexResult["Provider, static guidance or fallback"]
    PruneProvider --> Review
    CovexResult --> Review
    Maritime["MARITIME local task simulation"] --> Telemetry["Demo execution log"]
```

### Tenant isolation and authorization

The record path below describes the integrated CBC authorization flow. Broad legacy and demo handlers have separate boundaries and need their own release review.

```mermaid
flowchart TD
    Request["Incoming browser request"] --> Perimeter["Origin, body-size and security middleware"]
    Perimeter --> Clinical["CBC report route"]
    Clinical --> Session["Server-verified doctor session"]
    Session --> Care["Same-clinic encounter and active care consent"]
    Care --> Scope["Organization-scoped record query"]
    Scope --> Store[("Report and revision tables")]
    Perimeter --> Legacy["Separate demo and compatibility routes"]
    Legacy --> Fixtures["Fixture data and route-specific access checks"]
```

---

## Security and privacy

| Control | What to verify or review |
| --- | --- |
| Tenant and consent checks | The integrated CBC path verifies doctor identity, clinic context, encounter access, and active care consent. Review [CBC authorization](docs/CBC_RUNBOOK.md#api-and-persistence) and the [tenant query helper](backend/src/db/tenant.ts). |
| Request boundaries | The API applies header, origin, and body-size controls. The compatibility API and integrated API have their own middleware. Review [backend entry](backend/src/index.ts) and [compatibility API](apps/api/app.ts). |
| Minimizing data sent to providers | CBC browser parsing uses bundled assets. PRUNE scrubs specific identifier patterns. Provider calls, telemetry retention, and redaction coverage require separate review before handling real data. |
| Local infrastructure | Run local SQLite or the local Worker emulator with synthetic fixtures. Use the [integration Worker configuration](backend/wrangler.jsonc) for emulator checks and keep hosted service bindings out of local verification. |
| Release controls | The [security audit](docs/production-audit/04_SECURITY_AND_PRIVACY_AUDIT.md) and [release blockers](docs/production-audit/12_RELEASE_BLOCKERS.md) track outstanding dependency and authorization work. Formal privacy, clinical, or regulatory certification is outside the verified scope. |

---

<a id="performance-and-verification"></a>

## Performance and engineering verification

Fresh checks below use target revision `d28badc` in an isolated local checkout. Browser work used synthetic fixtures and blocked external provider traffic. The opening splash capture uses the local loader patch over the previous base revision.

| Check | Observed result |
| --- | --- |
| `npm run integration:build` | Passed. The root Vite build produced the local integration assets. |
| `npm run typecheck` | Passed for the root, backend, and CBC configurations. |
| Root Vitest and website Jest | 184 Vitest tests across 16 files and 12 Jest tests across four suites passed. |
| Flutter Web build and Flutter tests | Web build passed and 50 Flutter tests passed. |
| Integration Playwright workflow suite | All three existing cases stopped at the initial sign-in step. They expect an Email field on the ERP landing route. Independent demo captures verified the visible workspaces and a synthetic kiosk token end to end on local SQLite. |
| Standalone website build and lint | Standalone build stops on 30 TypeScript diagnostics. Website ESLint has no flat configuration. |
| Root Biome lint | Reports eight errors in the existing scope. |

Fresh local benchmark on Node 26.6.0 with seed 26047 and 500 synthetic cases. Across 1,000 calls per engine, mean runtimes were 0.0061 ms for Sentinel, 0.0077 ms for Rx-to-Shelf, 0.0137 ms for Drift Radar, and 0.0345 ms for ThreadPulse.

The checked-in [benchmark report](docs/benchmarks/RESULTS.md) is historical. It describes seeded synthetic allocation and drift experiments with 500 cases and reports four engine runtimes in a Node 20.20.1 environment. Its baseline deliberately omits important stock constraints, and the simulated BP ramps favor the model's baseline-adaptive detector. The run measures engineering mechanisms and provides no basis for real-world sensitivity, sustained throughput, or production cost claims.

---

## Repository structure

```text
JEEVIKA/
├── frontend/website/          # React ERP, kiosk, and public website
├── frontend/app/              # Flutter patient and clinical views
├── apps/web/                  # Root landing and ERP build entry points
├── apps/api/                  # Compatibility API and synthetic demo
├── apps/mobile/               # Expo client
├── backend/local/             # Synthetic SQLite integration server
├── backend/src/modules/       # Intake, records, operations, home, and AI routes
├── backend/migrations/        # Operational D1 SQL
├── backend/cbc-migrations/    # CBC-specific migration inputs
├── packages/engine/           # Deterministic engines and CBC inference
├── packages/shared/           # Schemas and interoperability helpers
├── packages/design/           # Shared landing markup and styles
├── docs/                      # PRD, audits, benchmarks, and galleries
└── tests/                     # Engine, API, integration, and browser tests
```

---

<a id="local-setup"></a>

## Local installation and setup

Use Node.js **22.13 or later**, npm, and an optional Flutter SDK with Dart **3.11.5 or later** for the mobile source. Keep real records out of the local demo and block outbound provider traffic during offline verification. The local server includes provider defaults even when environment variables are unset. The website can use its built-in demo session with the backend offline.

```bash
git clone https://github.com/DIVYANSH-GARG28/JEEVIKA.git
cd JEEVIKA
npm ci
npm ci --prefix frontend/website --ignore-scripts
```

| Command | What it does |
| --- | --- |
| `npm run integration:build` | Runs the root type checks and builds the integrated website into `dist/integration`. |
| `npm run integration:dev` | Builds the integration frontend, migrates and seeds local SQLite, and serves the site at `http://127.0.0.1:8790`. |
| `npm run typecheck` and `npm test` | Run the root compile checks and existing Vitest suite. |
| `npm test --prefix frontend/website -- --runInBand` | Runs the website Jest suite. |
| `npm run integration:e2e` | Runs the integration Playwright project after installing its browser. It starts a local server with a dedicated SQLite file. |
| `npm run integration:worker:migrate`, then `npm run integration:worker:dev` | Prepares and applies the local D1 migration set and starts the local integration Worker. Build the web assets first. |

For a frontend-only ERP session, run `npm run dev --prefix frontend/website` and open `http://localhost:5174`. Its Vite proxy forwards `/api` to port 8790 when that service is available. For Flutter, run `flutter pub get`, `flutter test`, and `flutter run` from [frontend/app](frontend/app).

---

<a id="deployment-status"></a>

## Deployment and release status

```mermaid
flowchart LR
    Checkout["Target GitHub checkout"] --> CI["GitHub Actions platform verification"]
    Checkout --> Local["Local integration build"]
    Local --> Offline["Node, static ERP assets and SQLite fixtures"]
    Local --> Emulator["Worker static-assets and D1 emulator path"]
    Checkout -.-> Worker["Configured Cloudflare Worker target"]
    Showcase["Vercel showcase"] --- Other["Separate deployed build"]
```

| Surface | Status |
| --- | --- |
| [Vercel showcase](https://jeevika-beta.vercel.app/) | Public reference surface. During review its HTML identified build `4ceddbba`, separate from the target source inspected here. |
| Local integration | Target source supports an integrated ERP build, synthetic SQLite fixtures, and a local Worker path. |
| Cloudflare targets | [Root Wrangler](wrangler.jsonc) and [integration Wrangler](backend/wrangler.jsonc) describe different targets. The configuration alone does not establish hosted migration state or production readiness. |
| Flutter and Expo | Flutter Web can be built locally. Native signing, store distribution, and device verification were outside this review. |

[Deployment notes](docs/DEPLOYMENT.md) include a historical AWS path. The newer [production-audit runbook](docs/production-audit/09_DEPLOYMENT_RUNBOOK.md) and checked-in Worker configuration describe the current local and edge paths.

---

<a id="roadmap"></a>

## Product impact and roadmap

The prototype makes handoffs visible and gives each role an inspectable artifact to review, such as an intake token, constrained stock plan, or follow-up trace. Clinical outcomes and operational savings still need independent evaluation.

- Complete role, consent, and session-hardening coverage across compatibility and record endpoints.
- Verify patient prescription retrieval and the full follow-up journey across clients.
- Resolve provider configuration and audit secret handling, fallback labels, and telemetry retention.
- Repeat dependency and infrastructure verification before a hosted rollout.
- Validate clinical workflows with appropriate review and complete native release signing and device tests.

Read the [progress tracker](docs/PROGRESS.md) and [release blockers](docs/production-audit/12_RELEASE_BLOCKERS.md) for implementation status.

---

## Contributors and project information

| Contributor | GitHub | Documented responsibilities |
| --- | --- | --- |
| **Divyansh Garg** | [@DIVYANSH-GARG28](https://github.com/DIVYANSH-GARG28) | Lead architecture and full-stack systems, Hono backend, zero-hardware triage, PRUNE, MARITIME telemetry, and platform verification. |
| **Divyansh Gupta** | [@Divyanshgupta2580](https://github.com/Divyanshgupta2580) | Clinical operations and EHR, OPD workflows, CBC, Pharmacy POS, and FEFO inventory. |
| **Ruchir Jain** | [@ruchir0015](https://github.com/ruchir0015) | Full-stack infrastructure, microservices, telemetry, and real-time synchronization. |
| **Savita Kumari** | [@SavitaK8](https://github.com/SavitaK8) | Frontend systems and UI design, responsive clinical interfaces, accessibility, and component architecture. |
| **Charu Singh** | [@singhcharuoct07](https://github.com/singhcharuoct07) | Clinical workflows and systems validation, healthcare schemas, and integration protocols. |
| **Dipak Choudhary** | [@VOIDXIO](https://github.com/VOIDXIO) | Backend systems and algorithmic optimization, data pipelines, caching, and performance. |

[Contributors and acknowledgments](CONTRIBUTORS.md) · [Product requirements](docs/PRD.md) · [Progress](docs/PROGRESS.md) · [Benchmark results](docs/benchmarks/RESULTS.md)

---

<div align="center">

<strong>JEEVIKA · जीविका</strong><br />
<em>Care Stays Connected. Decisions Stay Accountable.</em><br /><br />
<img src="frontend/website/public/assets/logo-jeevika.png" alt="JEEVIKA logo" width="120" />

</div>
