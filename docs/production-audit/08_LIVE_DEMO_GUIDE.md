# 08. Live Demo Guide

- **Local Production-Equivalent URL**: `http://127.0.0.1:8790`
- **Startup Command**:
  ```powershell
  cd d:\hwd\JEEVIKA
  npm run integration:build
  node --import tsx backend/local/server.ts
  ```
- **Verified Endpoints**:
  - `GET http://127.0.0.1:8790/healthz` -> `200 OK`
  - `GET http://127.0.0.1:8790/api/v1/capabilities` -> `200 OK`
  - `POST http://127.0.0.1:8790/api/v1/algorithms/sentinel` -> `200 OK`
