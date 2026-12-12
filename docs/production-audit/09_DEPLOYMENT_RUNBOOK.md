# 09. Deployment Runbook

1. **Install Dependencies**: `npm ci` (root) and `cd frontend/website && npm ci`.
2. **Build**: `npm run integration:build`.
3. **Database Migrations**:
   - D1: `npm run integration:worker:migrate`
   - Neon PostgreSQL (optional): Run `infra/neon/schema.sql` in Neon SQL Editor and set `DATABASE_URL` secret.
4. **Deploy Worker**: `npx wrangler deploy` (after setting secrets via `wrangler secret put`).
5. **Rollback**: `git checkout main` or `npx wrangler rollback`.
