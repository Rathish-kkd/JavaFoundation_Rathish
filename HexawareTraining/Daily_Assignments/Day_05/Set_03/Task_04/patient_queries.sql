USE hospital_patient_records;

-- Update
SELECT * FROM billing WHERE bill_id = 1;
UPDATE billing SET status = 'PAID' WHERE bill_id = 1;
SELECT * FROM billing WHERE bill_id = 1;

-- Delete
START TRANSACTION;
DELETE FROM billing WHERE visit_id = 10;
DELETE FROM visits WHERE visit_id = 10;
COMMIT;
SELECT * FROM visits;

-- Patients visited in December
SELECT DISTINCT p.patient_id, p.patient_name, p.address
FROM patients p
JOIN visits v ON p.patient_id = v.patient_id
WHERE MONTH(v.visit_date) = 12 AND YEAR(v.visit_date) = 2026;

-- Doctors by department
SELECT d.doctor_name, dp.department_name
FROM doctors d
JOIN departments dp ON d.department_id = dp.department_id
WHERE dp.department_name = 'Cardiology';
