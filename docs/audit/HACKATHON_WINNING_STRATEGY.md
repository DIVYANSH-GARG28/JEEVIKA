# Hackathon Winning Strategy

## 1. Core Differentiator
**"Algorithms Decide, AI Translates — Built for Indian OPDs"**: Unlike generic LLM wrappers, JEEVIKA combines deterministic clinical/operational engines (Sentinel, Rx-to-Shelf, Drift Radar, Vitalis) with curated Indian clinical knowledge (ICMR OPD STGs, PMBJP generic audit, AYUSH pharmacovigilance) and a PII-redacting Prune gateway.

## 2. 3-Minute Demo Journey
1. **Problem**: Overcrowded Indian OPD, 3-minute consultation, fragmented lab reports, generic vs branded Rx confusion.
2. **Intake & Privacy**: Patient intake with PII/Aadhaar redaction (`prune.test.ts` verified).
3. **Clinical Copilot**: Doctor views deterministic triage + ICMR OPD STG reference + PMBJP/AYUSH drug interaction check.
4. **Edge Case**: Malformed/oversized API payload or unapproved origin -> blocked at perimeter (`413` / `403`).

## 3. Judge Q&A (Selected Key Questions)
- **Q: How do you prevent LLM hallucinations in diagnosis?**
  - *Implemented*: Deterministic rule engines (`packages/engine/`) and curated static knowledge (`opdGuidelines.ts`, `pmbjpKnowledge.ts`). *Future*: Formal clinical trial validation.
- **Q: How do you protect patient PII when calling external LLMs?**
  - *Implemented & Tested*: Prune gateway strips PII/Aadhaar before upstream routing (`tests/prune.test.ts`).
- **Q: What happens if the internet or AI provider goes down?**
  - *Implemented*: Deterministic engines and curated local knowledge bases continue operating without external LLM calls.
