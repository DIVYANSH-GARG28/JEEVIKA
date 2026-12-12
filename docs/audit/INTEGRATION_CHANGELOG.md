# Integration Changelog

## Branch: `integration/repo-b-audit` (from `main` at `f67ac06`)

### 1. API Origin Allowlist Hardening (from Repo B `225e9ef`)
- **File**: `apps/api/app.ts`
- **Change**: Replaced permissive `origin.endsWith(".pages.dev")` and `origin.includes("localhost")` checks with explicit allowlist (`https://dhaaga-web.pages.dev`, `https://ayuseva.pages.dev`) and anchored `^https?:\/\/(?:localhost|127\.0\.0\.1)(?::\d+)?$` regex.
- **Justification**: Prevents unauthorized `.pages.dev` subdomains or crafted hostnames containing `localhost` from bypassing CORS.

### 2. Local Worker Binding Guard (from Repo B `f581fb2`)
- **Files**: `scripts/local-worker-config.ts`, `tests/local-worker-config.test.ts`
- **Change**: Added `assertLocalWorkerConfig()` using strict Zod validation to ensure `backend/wrangler.jsonc` only binds ephemeral local resources (adapted `version_metadata` as optional to match Repo A's `backend/wrangler.jsonc`).
- **Justification**: Prevents accidental remote D1 or production service bindings during local/CI verification.
