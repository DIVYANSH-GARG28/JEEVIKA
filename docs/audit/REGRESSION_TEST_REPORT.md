# Regression Test Report

## 1. Baseline (Repository A before integration)
- `npm test` (`vitest run`): **16 test files passed, 184 tests passed** (5.85s).
- `npm run typecheck`: **Passed** (`tsc --noEmit`, `backend/tsconfig.json`, `tsconfig.cbc.json`).
- `npm run lint` (`biome check`): **Failed** (96 errors, 136 warnings — pre-existing formatting/non-null assertions and Windows glob issue on `scripts/*.ts`).
- `npm run integration:build`: **Failed** (`frontend/website/src/App.tsx` could not resolve `react-router-dom` because `frontend/website/package.json` dependencies are not installed in root `node_modules`).

## 2. Post-Integration (Branch `integration/repo-b-audit`)
- `npm test` (`vitest run`): **17 test files passed, 185 tests passed** (5.31s).
  - Includes new `tests/local-worker-config.test.ts` (1 test passed).
  - All 16 existing test files (184 tests) continue to pass.
- `npm run typecheck`: **Passed** (0 errors).

## 3. Unexecuted / Blocked Checks
- `npm run e2e` / `npm run integration:e2e` (Playwright): Not executed in this session.
- `frontend/website` build: Blocked until `npm ci` is run inside `frontend/website/`.
