# 04. Security & Privacy Audit

## Implemented Safeguards
- **CORS & Origin Allowlist**: Hardened in `apps/api/app.ts` to explicit `.pages.dev` hosts and anchored `localhost`/`127.0.0.1` regex; `backend/src/index.ts` enforces `ALLOWED_ORIGINS`.
- **Perimeter Headers & Body Bounds**: `secureHeaders` and `bodyLimit` (32KB) active in `backend/src/index.ts`.
- **PII Redaction**: `tests/prune.test.ts` verifies Aadhaar/PII stripping before upstream AI routing.
- **Local Worker Guard**: `scripts/local-worker-config.ts` blocks accidental remote D1/service bindings.

## Remaining Vulnerabilities & Risks
- **Dependency Vulnerabilities**: 63 vulnerabilities in `frontend/website` (3 critical, 24 high) and 9 in root (3 high).
- **Deferred Auth Hardening**: Repo B's `0023_authorization_boundaries.sql` and `0024_credential_session_revocation.sql` are not yet ported.
- **ABDM / DPDP**: Not formally audited or certified.
