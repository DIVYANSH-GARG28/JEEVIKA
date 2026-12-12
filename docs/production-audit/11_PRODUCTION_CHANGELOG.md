# 11. Production Changelog

- `apps/api/app.ts`: Hardened CORS origin allowlist (from Repo B `225e9ef`).
- `scripts/local-worker-config.ts`, `tests/local-worker-config.test.ts`: Added local Worker binding guard (from Repo B `f581fb2`).
- `backend/src/db/neon.ts`, `infra/neon/schema.sql`, `package.json`: Added `@neondatabase/serverless` adapter and PostgreSQL prescription schema.
- `.env.example`: Documented `DATABASE_URL=` safely.
