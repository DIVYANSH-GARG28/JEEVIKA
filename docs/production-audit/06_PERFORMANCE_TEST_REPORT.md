# 06. Performance Test Report

- **Frontend Production Build**: 3088 modules transformed in 31.25s (`vite build --config frontend/website/vite.config.ts`). Note: `erp-CTQMj-PS.js` chunk is ~1.02 MB (above 500 KB warning threshold).
- **Vitest Suite**: 17 test files (185 tests) completed in 7.12s.
- **Load Testing**: High-concurrency load tests (10/25/50/100 concurrent users) were **not executed** in this session; throughput/P95 latency under load remain unverified.
