# Healthcare Trust & Safety Audit

## 1. Clinical Safety & AI Guardrails
- **Deterministic Core**: `AGENTS.md` enforces "Algorithms Decide, AI Translates" — deterministic TypeScript engines (`packages/engine/`, `vitalis_engine`, `her_engine`, `cbc`) make clinical/operational decisions, while LLMs format/translate.
- **PII Redaction**: Verified by `tests/prune.test.ts` ("sanitizes patient PII/Aadhaar before upstream routing").
- **Clinical Knowledge Grounding**: Repo A's `opdGuidelines.ts` (ICMR OPD STGs), `labKnowledge.ts`, and `pmbjpKnowledge.ts` (PMBJP + AYUSH pharmacovigilance) provide structured, deterministic reference data rather than unconstrained LLM generation.

## 2. Doubt-Resolution Matrix

| Stakeholder | Concern | Journey Point | Current Response | Proposed / Verified Mitigation |
|---|---|---|---|---|
| Patient | Is this medical advice or general info? | Triage / Covex Consult | AI response returned | Display clear non-diagnostic disclaimer & emergency 108/112 escalation banner at point of care. |
| Patient | Is my Aadhaar/phone leaked to external AI? | Intake / Prune | Redacted via Prune gateway | Verified in `tests/prune.test.ts`; surface "PII Redacted" indicator in UI. |
| Doctor | Can I verify AI-assisted OPD recommendations? | Consultation / Rx Audit | ICMR STGs & PMBJP data | Show source citation (`ICMR STG`, `PMBJP`) alongside every recommendation. |
| Admin | Can local dev leak to production D1? | Local Worker / CI | Unchecked in Repo A | Now blocked by `scripts/local-worker-config.ts` (`tests/local-worker-config.test.ts`). |

## 3. Identified Gaps
- **ABDM / DPDP Compliance**: Not formally verified in code; do not claim certified compliance without legal/security audit.
- **Authorization Boundaries**: Repo B's `0023_authorization_boundaries.sql` and `0024_credential_session_revocation.sql` are not yet in Repo A.
