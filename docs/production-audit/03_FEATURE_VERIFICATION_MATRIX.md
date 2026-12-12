# 03. Feature Verification Matrix

| Feature | Entry Point | Status | Verification Evidence |
|---|---|---|---|
| Health & Capabilities | `GET /healthz`, `GET /api/v1/capabilities` | **Fully Implemented** | Live `200 OK` on `http://127.0.0.1:8790` |
| Deterministic Engines (Sentinel, Vitalis, HER, CBC) | `packages/engine/`, `/api/v1/algorithms/*` | **Fully Implemented** | `vitest`: `engine.test.ts` (33), `vitalis_engine.test.ts` (22), `her_engine.test.ts` (14), `cbc.test.ts` (6) |
| PII Redaction (Prune) | `backend/src/modules/prune/` | **Fully Implemented** | `tests/prune.test.ts` (6/6 passed) |
| Local Worker Binding Guard | `scripts/local-worker-config.ts` | **Fully Implemented** | `tests/local-worker-config.test.ts` (1/1 passed) |
| Neon PostgreSQL Adapter | `backend/src/db/neon.ts`, `infra/neon/schema.sql` | **Partially Implemented** | Typechecked; live DB connection unverified (`DATABASE_URL` missing) |
| Covexcode Live AI | `/covex/consult`, `/ops/rx-audit`, `/documents/analyze` | **Blocked (Credentials)** | `COVEXCODE_API_KEY*` missing; static knowledge bases active |
| Patient Prescription History | `patient_auth` | **Missing / Gap** | DB tables exist (`0001`, `0002`), no patient-facing history endpoint |
