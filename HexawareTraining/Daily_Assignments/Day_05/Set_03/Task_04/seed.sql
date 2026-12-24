USE hospital_patient_records;

INSERT INTO departments (department_name) VALUES
('Cardiology'), ('Neurology'), ('Orthopedics'), ('General Medicine'), ('Dermatology');

INSERT INTO patients (patient_name, address) VALUES
('Arun','Coimbatore'), ('Priya','Chennai'), ('Karthik','Madurai'), ('Divya','Salem'), ('Ravi','Erode');

INSERT INTO doctors (doctor_name, department_id) VALUES
('Dr. Kumar',1), ('Dr. Ravi',1), ('Dr. Meena',2), ('Dr. Suresh',3), ('Dr. Priya',4), ('Dr. Devi',5);

INSERT INTO visits (patient_id, doctor_id, visit_date, diagnosis, prescription) VALUES
(1,1,'2026-12-01','Hypertension','Blood pressure medication'),
(2,3,'2026-12-03','Migraine','Pain relief medication'),
(3,4,'2026-12-05','Joint pain','Physiotherapy'),
(4,5,'2026-12-07','Fever','Rest and fluids'),
(5,6,'2026-12-09','Skin allergy','Antihistamine'),
(1,2,'2026-12-12','Follow-up','Continue medication'),
(2,5,'2026-11-10','Cold','Rest and fluids'),
(3,4,'2026-11-15','Back pain','Physiotherapy'),
(4,3,'2026-11-20','Headache','Pain relief medication'),
(5,5,'2026-11-25','Fever','Rest and fluids');

INSERT INTO billing (visit_id, bill_amount) VALUES
(1,1500),(2,1200),(3,2000),(4,500),(5,800),(6,1000),(7,400),(8,1800),(9,900),(10,600);

SELECT * FROM patients;
SELECT * FROM doctors;
SELECT * FROM visits;
SELECT * FROM billing;
