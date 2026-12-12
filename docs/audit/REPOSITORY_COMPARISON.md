# Repository Comparison: JEEVIKA (Repository A vs Repository B)

## 1. Executive Summary
- **Repository A (`d:\hwd\JEEVIKA`, `DIVYANSH-GARG28/JEEVIKA`)**: Primary codebase. Stronger in **clinical AI knowledge & Indian OPD workflows** (Covexcode `/covex/consult`, `/covex/guidelines` with ICMR OPD STGs, `/documents/analyze` with curated lab biomarker knowledge, `/ops/rx-audit` with PMBJP + AYUSH pharmacovigilance, `/ops/hq/forecast` outbreak playbooks, and DeepSeek SOAP generation).
- **Repository B (`Divyanshgupta2580/JEEVIKA`, cloned to `$env:TEMP\jeevika-repo-b`)**: Secondary codebase. Stronger in **security hardening, tenant isolation, billing/continuity modules, and CI/test coverage** (91 backend files vs 45; 70 test files vs 23; migrations `0007`–`0024`; explicit API/tenant authorization boundaries; credential revocation; API body bounds; payment callback replay checks; local Worker binding guards; dependency patches).

## 2. Weighted Hackathon Winning Evaluation

| Criterion | Weight | Repo A | Repo B | Superior | Key Evidence |
|---|---:|---:|---:|---|---|
| Healthcare problem relevance | 12 | 10 | 9 | Repo A | Repo A has ICMR OPD STGs, PMBJP+AYUSH pharmacovigilance, lab biomarker knowledge. |
| Patient safety & clinical responsibility | 12 | 9 | 10 | Repo B | Repo A has deterministic engines + PII redaction (`prune.test.ts`); Repo B adds `authorization-boundaries`, `emergency-access`, `prescription-review`. |
| Functional completeness | 12 | 8 | 10 | Repo B | Repo B has full `billing/`, `continuity/`, `clinical_ops/`, `dispensing/`, `patient_experience/`, migrations `0007`–`0024`. |
| Real-world operational feasibility | 10 | 8 | 9 | Repo B | Repo B includes Razorpay replay checks, ward transfers, stock write-offs, procurement. |
| Technical architecture & reliability | 10 | 8 | 9 | Repo B | Both share Cloudflare Workers + D1 + Hono + Zod; Repo B adds local Worker binding guards & PostgreSQL pilot verification. |
| Innovation & differentiation | 10 | 9 | 8 | Repo A | Repo A's Covexcode + ICMR STGs + PMBJP/AYUSH knowledge + deterministic Vitalis/Sentinel engines. |
| User experience & accessibility | 8 | 6 | 7 | Repo B | Repo B has refreshed UI screenshots and mobile session security (`6cfb3a5`). |
| Privacy & security | 8 | 6 | 8 | Repo B | Repo B has `225e9ef` (origin/body bounds), `28d2bad` (auth boundaries), `a7cb5f8` (credential revocation), `7b0e9d9` (dependency patches). |
| Demonstration effectiveness | 8 | 7 | 7 | Tie | Repo A has `demo_video_player.html` & `record_human_demo.mjs`; Repo B has 12+ Playwright specs. |
| Indian healthcare adaptability | 6 | 6 | 5 | Repo A | Repo A's PMBJP generic audit, AYUSH pharmacovigilance, ICMR OPD STGs, Sarvam speech support. |
| Scalability & sustainability | 4 | 3 | 4 | Repo B | Repo B has `infra/postgres-pilot/`, pinned CI tooling, and 70 test files. |
| **Total** | **100** | **80** | **86** | **Repo B** | **Post-integration Repo A (with ported security & guards): 83/100** |

## 3. Feature-Level Integration Decisions
- **API Origin & Perimeter Hardening (`225e9ef`)**: **PORT B** — Replaced wildcard `.pages.dev` / substring `localhost` origin checks in `apps/api/app.ts` with exact allowlist + anchored regex.
- **Local Worker Binding Guards (`f581fb2`)**: **PORT B** — Added `scripts/local-worker-config.ts` and `tests/local-worker-config.test.ts` (adapted `version_metadata` as optional for Repo A's `backend/wrangler.jsonc`).
- **Covexcode Clinical Knowledge (`covexcode/`, `opdGuidelines.ts`, `labKnowledge.ts`, `pmbjpKnowledge.ts`)**: **KEEP A** — Unique Indian clinical value absent in Repo B.
- **Full `billing/`, `continuity/`, `migrations/0007-0024`**: **DEFER** — High schema/route surface area; requires dedicated migration & Playwright verification before porting.
- **Frontend `integration:build`**: **REFACTOR / FIX** — `frontend/website/package.json` dependencies are separate from root `package.json` and need `npm ci` inside `frontend/website` before building.
