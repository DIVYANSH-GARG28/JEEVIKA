# 10. Operations Runbook

- **Health Check**: Poll `GET /healthz` and `GET /api/v1/capabilities`.
- **Incident Response**:
  - *AI Provider Down*: Deterministic engines (`packages/engine/`) and static knowledge bases continue operating; surface temporary AI unavailability to user.
  - *Database Failure*: Check D1 binding / Neon `DATABASE_URL` connectivity; never log PHI in error traces.
  - *Security Incident*: Rotate Wrangler secrets (`COVEXCODE_API_KEY*`, `DATABASE_URL`, `PRUNE_API_KEY`) immediately.
