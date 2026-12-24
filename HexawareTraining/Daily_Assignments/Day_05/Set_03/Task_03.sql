CREATE DATABASE hospital_test;
USE hospital_test;
CREATE TABLE patient_test (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(50)
) ENGINE=InnoDB;
INSERT INTO patient_test (patient_name) VALUES ('Arun'), ('Priya');
SHOW TABLES;
SELECT * FROM patient_test;

-- Step 2
ALTER TABLE patient_test RENAME TO patient_records;
SHOW TABLES;
SELECT * FROM patient_records;

-- Step 3
SHOW VARIABLES LIKE 'datadir';
SHOW VARIABLES LIKE 'innodb_file_per_table';

-- Step 4: removes only the test database
DROP DATABASE hospital_test;
SHOW DATABASES;

-- Step 5
CREATE DATABASE hospital_test;
USE hospital_test;
SHOW DATABASES;
SHOW TABLES
