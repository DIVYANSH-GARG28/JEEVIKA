# 01. API & Dependency Audit

## External Services & Credentials
- **Local D1 / SQLite** (`INTEGRATION_DB=.local/integration.sqlite`): Operational locally without external credentials.
- **Neon Serverless PostgreSQL** (`DATABASE_URL`): **Missing** in `.env` / `.dev.vars`. Adapter implemented in `backend/src/db/neon.ts`; schema in `infra/neon/schema.sql`.
- **Covexcode LLM** (`COVEXCODE_API_KEY`, `COVEXCODE_API_KEY_COPILOT`, `COVEXCODE_API_KEY_INTAKE`, `COVEXCODE_API_KEY_RX_AUDIT`, `COVEXCODE_API_KEY_EMERGENCY`, `COVEXCODE_API_KEY_DIAGNOSTICS`, `COVEXCODE_API_KEY_HQ_ANALYTICS`): **Missing**. Live LLM calls fail/fallback; deterministic engines and curated knowledge bases remain operational.
- **Prune Gateway** (`PRUNE_API_KEY`): **Missing**. PII-redaction unit tests (`tests/prune.test.ts`) pass locally.
- **Sarvam AI** (`SARVAM_API_KEY`, `SARVAM_SPEECH_ENABLED=false`): **Missing / Disabled**.
- **Maritime** (`MARITIME_API_KEY`): **Missing**. Local deterministic pharmacopoeia cross-check active.
- **Ollama** (`OLLAMA_BASE_URL=http://127.0.0.1:11434`): **Unverified** (optional local privacy node).

## Package Vulnerabilities
- `frontend/website`: `npm ci` reported **63 vulnerabilities** (1 low, 35 moderate, 24 high, 3 critical).
- Root `package.json`: `npm install @neondatabase/serverless` reported **9 vulnerabilities** (6 moderate, 3 high).
