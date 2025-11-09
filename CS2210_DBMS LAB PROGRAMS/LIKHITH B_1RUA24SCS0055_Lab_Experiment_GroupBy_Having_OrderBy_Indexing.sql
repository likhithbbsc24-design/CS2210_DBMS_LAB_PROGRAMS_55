-- ======================================================================
-- Lab Experiment – GROUP BY, HAVING, ORDER BY and INDEXING
-- ======================================================================

-- Objective:
-- 1. To understand and apply the SQL GROUP BY clause to group rows based on column values and perform aggregate operations.
-- 2. To explore the HAVING clause for filtering grouped data post aggregation.
-- 3. To use the ORDER BY clause to sort query results in ascending or descending order.
-- 4. To implement Indexing in SQL for improving query performance.

-- ======================================================================
-- Step 1: Create Database
DROP DATABASE IF EXISTS HospitalDB;
CREATE DATABASE HospitalDB;
USE HospitalDB;

-- ======================================================================
-- Step 2: Create Tables
-- Create the relational schema for Patients and Visits.

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(50),
    age INT,
    gender VARCHAR(10)
);

CREATE TABLE Visits (
    visit_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    visit_date DATE,
    doctor_id INT,
    diagnosis VARCHAR(100),
    treatment_cost DECIMAL(10,2),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- OUTPUT:
-- (After creating tables, run DESC Patients; and DESC Visits; to verify structure.)
-- WRITE YOUR OUTPUT BELOW
 
 DESC Patients;
 
 -- Field,        Type,           Null, Key, Default,  Extra
 -- 'patient_id', 'int',          'NO', 'PRI', NULL, ' auto_increment'
-- 'patient_name','varchar(50)',  'YES', '',   NULL, ''
-- 'age',         'int',          'YES', '',   NULL, ''
--  'gender',    'varchar(10)',   'YES', '',   NULL, ''

DESC Visits;

-- Field,         Type,  Null,  Key,  Default,  Extra
-- 'visit_id',   'int',  'NO', 'PRI', NULL, '  auto_increment'
-- 'visit_date', 'date', 'YES', '',   NULL, ''
-- 'treatment_cost', 'decimal(10,2)', 'YES', '', NULL, ''
-- 'patient_id', 'int',  'YES', 'MUL', NULL, ''
-- 'doctor_id',  'int',  'YES', '',   NULL, ''
-- 'diagnosis',  'varchar(100)', 'YES', '', NULL, ''


-- ======================================================================
-- Step 3: Insert Sample Data
-- Insert sample records into both tables.
-- Add at least 5 patients and 8–10 visit records with varying diagnoses and treatment costs.
-- WRITE YOUR QUERIES BELOW
INSERT INTO Patients (patient_name, age, gender) VALUES
('Alice Smith', 29, 'Female'),
('Bob Johnson', 45, 'Male'),
('Charlie Lee', 35, 'Male'),
('Diana Patel', 52, 'Female'),
('Ethan Brown', 40, 'Male');

INSERT INTO Visits (patient_id, visit_date, doctor_id, diagnosis, treatment_cost) VALUES
(1, '2025-10-01', 101, 'Flu', 120.00),
(2, '2025-10-02', 102, 'Diabetes', 350.00),
(3, '2025-10-03', 101, 'Flu', 150.00),
(4, '2025-10-04', 103, 'Hypertension', 400.00),
(5, '2025-10-05', 102, 'Diabetes', 320.00),
(1, '2025-10-06', 104, 'Allergy', 180.00),
(2, '2025-10-07', 103, 'Flu', 140.00),
(3, '2025-10-08', 104, 'Hypertension', 410.00),
(4, '2025-10-09', 101, 'Allergy', 200.00);

-- OUTPUT:
-- (Run SELECT * FROM Patients; and SELECT * FROM Visits; to verify inserted data.)
-- WRITE YOUR OUTPUT BELOW
-- output

SELECT * FROM Patients;

-- patient_id, patient_name, age, gender
-- '1',      'Alice Smith', '29', 'Female'
-- '2',      'Bob Johnson', '45', 'Male'
-- '3',      'Charlie Lee', '35', 'Male'
-- '4',      'Diana Patel', '52', 'Female'
-- '5',      'Ethan Brown', '40', 'Male'

SELECT * FROM Visits;

--  visit_id, patient_id, visit_date, doctor_id, diagnosis, treatment_cost
--  '1', '1', '2025-10-01', '101', 'Flu', '120.00'
--  '2', '2', '2025-10-02', '102', 'Diabetes', '350.00'
--  '3', '3', '2025-10-03', '101', 'Flu', '150.00'
--  '4', '4', '2025-10-04', '103', 'Hypertension', '400.00'
--  '5', '5', '2025-10-05', '102', 'Diabetes', '320.00'
--  '6', '1', '2025-10-06', '104', 'Allergy', '180.00'
--  '7', '2', '2025-10-07', '103', 'Flu', '140.00'
--  '8', '3', '2025-10-08', '104', 'Hypertension', '410.00'
--  '9', '4', '2025-10-09', '101', 'Allergy', '200.00'

-- ======================================================================
-- QUICK INTRODUCTION (for notes)
-- GROUP BY: Groups rows sharing a value and performs aggregate functions like SUM(), COUNT(), AVG().
-- HAVING: Filters grouped data after aggregation.
-- ORDER BY: Sorts query results (ASC by default, DESC for descending order).
-- INDEXING: Improves query performance by creating a quick lookup on key columns.

-- ======================================================================
-- STUDENT ACTIVITY TASKS
-- ======================================================================

-- Task 1: Grouping Data by Diagnosis
-- Group the data based on diagnosis and calculate the average treatment cost for each diagnosis.
-- WRITE YOUR QUERY BELOW

SELECT diagnosis, 
       AVG(treatment_cost) AS avg_treatment_cost
FROM Visits
GROUP BY diagnosis;

-- OUTPUT:
-- WRITE YOUR OUTPUT BELOW

-- diagnosis, avg_treatment_cost
-- 'Flu',       '136.666667'
-- 'Diabetes',  '335.000000'
-- 'Hypertension', '405.000000'
-- 'Allergy',    '190.000000'



-- ======================================================================
-- Task 2: Filtering with HAVING Clause
-- Filter the grouped data to show only diagnoses where the average treatment cost is greater than 200.
-- WRITE YOUR QUERY BELOW
SELECT diagnosis, 
       AVG(treatment_cost) AS avg_treatment_cost
FROM Visits
GROUP BY diagnosis
HAVING AVG(treatment_cost) > 200;


-- OUTPUT:
-- WRITE YOUR OUTPUT BELOW
-- diagnosis,    avg_treatment_cost
-- 'Diabetes',    '335.000000'
-- 'Hypertension', '405.000000'



-- ======================================================================
-- Task 3: Sorting the Results
-- Sort the results from Task 1 in descending order of average treatment cost.
-- WRITE YOUR QUERY BELOW
SELECT diagnosis, 
       AVG(treatment_cost) AS avg_treatment_cost
FROM Visits
GROUP BY diagnosis
ORDER BY avg_treatment_cost DESC;


-- OUTPUT:
-- WRITE YOUR OUTPUT BELOW
-- diagnosis,      avg_treatment_cost
-- 'Hypertension', '405.000000'
-- 'Diabetes',     '335.000000'
-- 'Allergy',      '190.000000'
-- 'Flu',          '136.666667'



-- ======================================================================
-- Task 4: Optimizing with Indexes
-- Create an index on the patient_id column in the Visits table to improve performance.
-- Then run a query that retrieves all visits for a particular patient.
-- WRITE YOUR QUERIES BELOW
CREATE INDEX idx_patient_id ON Visits(patient_id);

SHOW INDEX FROM Visits;
-- Table, Non_unique, Key_name, Seq_in_index, Column_name, Collation, Cardinality, Sub_part, Packed, Null, Index_type, Comment, Index_comment, Visible, Expression
-- 'visits', '0',   'PRIMARY',        '1',    'visit_id',    'A',        '9',       NULL, NULL, '',    'BTREE', '', '',  'YES',   NULL
-- 'visits', '1',   'idx_patient_id', '1',   'patient_id',   'A',        '5',       NULL, NULL, 'YES', 'BTREE', '', '',  'YES',    NULL

SELECT * FROM Visits
WHERE patient_id = 2;


-- OUTPUT:
-- (Verify index creation using SHOW INDEX FROM Visits;)
-- WRITE YOUR OUTPUT BELOW
-- visit_id, patient_id, visit_date, doctor_id, diagnosis, treatment_cost
-- '2',          '2',   '2025-10-02', '102',   'Diabetes', '350.00'
-- '7',          '2',   '2025-10-07', '103',   'Flu',      '140.00'



-- ======================================================================
-- END OF EXPERIMENT
-- ======================================================================