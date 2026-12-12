-- Neon Serverless PostgreSQL Schema (Core Prescriptions & Tenant Isolation)
-- Adapted from JEEVIKA D1 migrations (0001, 0002) for PostgreSQL

CREATE TABLE IF NOT EXISTS prescriptions (
  org_id TEXT NOT NULL,
  id TEXT NOT NULL,
  encounter_id TEXT NOT NULL,
  patient_id TEXT NOT NULL,
  clinician_id TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'draft',
  notes TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (org_id, id)
);

CREATE INDEX IF NOT EXISTS idx_prescriptions_org_encounter
  ON prescriptions (org_id, encounter_id);

CREATE INDEX IF NOT EXISTS idx_prescriptions_org_patient
  ON prescriptions (org_id, patient_id);

CREATE TABLE IF NOT EXISTS signed_prescriptions (
  org_id TEXT NOT NULL,
  id TEXT NOT NULL,
  encounter_id TEXT NOT NULL,
  clinic_id TEXT NOT NULL,
  patient_id TEXT NOT NULL,
  clinician_id TEXT NOT NULL,
  signed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (org_id, id)
);

CREATE TABLE IF NOT EXISTS prescription_lines (
  org_id TEXT NOT NULL,
  id TEXT NOT NULL,
  prescription_id TEXT NOT NULL,
  sku_id TEXT NOT NULL,
  dosage TEXT NOT NULL,
  units INTEGER NOT NULL CHECK (units > 0),
  course_end DATE NOT NULL,
  PRIMARY KEY (org_id, id),
  UNIQUE (org_id, prescription_id, sku_id),
  FOREIGN KEY (org_id, prescription_id) REFERENCES signed_prescriptions (org_id, id)
);

-- Immutability guard for signed prescriptions
CREATE OR REPLACE FUNCTION prevent_signed_prescription_mutation()
RETURNS TRIGGER AS $$
BEGIN
  RAISE EXCEPTION 'SIGNED_PRESCRIPTION_IMMUTABLE';
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_signed_prescription_immutable ON signed_prescriptions;
CREATE TRIGGER trg_signed_prescription_immutable
  BEFORE UPDATE OR DELETE ON signed_prescriptions
  FOR EACH ROW EXECUTE FUNCTION prevent_signed_prescription_mutation();

DROP TRIGGER IF EXISTS trg_prescription_lines_immutable ON prescription_lines;
CREATE TRIGGER trg_prescription_lines_immutable
  BEFORE UPDATE OR DELETE ON prescription_lines
  FOR EACH ROW EXECUTE FUNCTION prevent_signed_prescription_mutation();
