# 12. Release Blockers

1. **Missing External Credentials**: `COVEXCODE_API_KEY*`, `PRUNE_API_KEY`, `SARVAM_API_KEY`, `MARITIME_API_KEY`, and `DATABASE_URL` (Neon) are not configured in `.env` / `.dev.vars`.
2. **Dependency Vulnerabilities**: 63 vulnerabilities in `frontend/website` (3 critical, 24 high) and 9 in root (3 high).
3. **Deferred Authorization Boundaries**: Repo B's `0023_authorization_boundaries.sql` and `0024_credential_session_revocation.sql` are not yet integrated.
4. **Patient Prescription History Endpoint**: Missing patient-facing prescription retrieval endpoint in `patient_auth`.
5. **Load & Clinical/Legal Approval**: No high-concurrency load test or formal DPDP/ABDM/clinical certification.
