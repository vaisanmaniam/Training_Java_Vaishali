USE day10_hospital;
INSERT INTO admission(patient_name,ward_id) VALUES('Patient Two',1);
-- Expected error: ward 1 is now full.
-- INSERT INTO admission(patient_name,ward_id) VALUES('Patient Three',1);
UPDATE admission SET admission_status='DISCHARGED' WHERE patient_name='Patient Two';
DELETE FROM admission WHERE patient_name='Patient Two';
INSERT INTO admission(patient_name,ward_id) VALUES('Maternity A',2),('Maternity B',2);
-- To test multi-row rollback, ward 2 now has two occupied beds; this two-row statement should fail as a whole:
-- INSERT INTO admission(patient_name,ward_id) VALUES('Maternity C',2),('Maternity D',2);
SELECT * FROM admission_audit; SELECT * FROM admission;
SELECT TRIGGER_NAME,EVENT_MANIPULATION,ACTION_TIMING FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA='day10_hospital';
