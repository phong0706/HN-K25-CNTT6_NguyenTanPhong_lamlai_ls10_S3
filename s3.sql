CREATE DATABASE IF NOT EXISTS hospital_finance_db;
USE hospital_finance_db;

CREATE TABLE medical_sections (
    section_id INT PRIMARY KEY,
    section_name VARCHAR(100)
);

CREATE TABLE patient_list (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100)
);

CREATE TABLE payment_records (
    record_id INT PRIMARY KEY,
    patient_id INT,
    section_id INT,
    total_fee DECIMAL(10, 2)
);

INSERT INTO medical_sections VALUES (1, 'Cardiology'), (2, 'Orthopedics');

INSERT INTO patient_list VALUES (1, 'Alice Johnson'), (2, 'Bob Smith'), (3, 'Charlie Brown');

INSERT INTO payment_records VALUES 
(101, 1, 1, 550.00), 
(102, 2, 1, 350.00), 
(103, 3, 2, 1100.00);

CREATE VIEW section_revenue_report AS
SELECT 
    s.section_name,
    COUNT(DISTINCT p.patient_id) AS patient_count,
    SUM(p.total_fee) AS revenue_sum
FROM medical_sections s
LEFT JOIN payment_records p ON s.section_id = p.section_id
GROUP BY s.section_id, s.section_name;

SELECT section_name, patient_count, revenue_sum 
FROM section_revenue_report;