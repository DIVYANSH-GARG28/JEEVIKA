# Integration Plan

## 1. Strategy
Preserve Repository A (`d:\hwd\JEEVIKA`) as the primary codebase on branch `integration/repo-b-audit` and selectively port high-impact, low-risk security and reliability hardening from Repository B (`$env:TEMP\jeevika-repo-b`).

## 2. Selected Features & Sequence
1. **Perimeter Origin Allowlist (`apps/api/app.ts`)**: Replace permissive `.pages.dev` suffix and `localhost` substring matching with explicit origin allowlist (`https://dhaaga-web.pages.dev`, `https://ayuseva.pages.dev`) and anchored `localhost`/`127.0.0.1` regex.
2. **Local Worker Binding Guard (`scripts/local-worker-config.ts`, `tests/local-worker-config.test.ts`)**: Enforce strict Zod validation on `backend/wrangler.jsonc` so local/integration runs cannot accidentally bind remote D1 or production service bindings.
3. **Deferred Items**: Migrations `0007`–`0024`, `billing/razorpay.ts`, `authorization-boundaries.ts`, and `frontend/website` dependency alignment are deferred to a dedicated phase with full D1 migration testing.

## 3. Acceptance Criteria & Rollback
- **Acceptance**: `npm test` (17/17 files, 185/185 tests) and `npm run typecheck` pass with zero regressions.
- **Rollback**: `git checkout main` or `git revert <commit>` on `integration/repo-b-audit`.
