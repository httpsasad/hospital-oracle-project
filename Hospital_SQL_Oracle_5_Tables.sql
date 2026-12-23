-- ============================================================
-- HOSPITAL MANAGEMENT SYSTEM
-- Simple SQL Queries for ORACLE
-- Only 5 tables: Patients, Doctors, Appointments, Medicines, Bills
-- Topics: DDL, DML, DQL, DCL, TCL, JOIN
-- Software: Oracle Live SQL / Oracle SQL Developer / SQL*Plus
--
-- NOTE (XAMPP/MySQL se farq):
-- 1. Oracle mein CREATE DATABASE / USE nahi hota.
--    Tables aapke apne schema (user) mein banti hain.
-- 2. AUTO_INCREMENT ki jagah SEQUENCE use hota hai.
-- 3. VARCHAR ki jagah VARCHAR2, INT ki jagah NUMBER.
-- 4. Ek INSERT mein sirf ek row (Oracle classic style).
-- 5. Date likhne ke liye DATE 'YYYY-MM-DD' use karein.
-- 6. LIMIT ki jagah FETCH FIRST ... ROWS ONLY.
-- 7. CURDATE() ki jagah SYSDATE.
-- Queries isi order mein run karein.
-- ============================================================


-- ============================================================
-- 1. TABLES BANANA -- DDL
-- ============================================================

CREATE TABLE patients (
    patient_id   NUMBER PRIMARY KEY,
    patient_name VARCHAR2(50),
    age          NUMBER,
    gender       VARCHAR2(10),
    phone        VARCHAR2(20)
);

CREATE TABLE doctors (
    doctor_id      NUMBER PRIMARY KEY,
    doctor_name    VARCHAR2(50),
    specialization VARCHAR2(50),
    phone          VARCHAR2(20),
    fee            NUMBER
);

CREATE TABLE appointments (
    appointment_id   NUMBER PRIMARY KEY,
    patient_id       NUMBER,
    doctor_id        NUMBER,
    appointment_date DATE,
    status           VARCHAR2(20)
);

CREATE TABLE medicines (
    medicine_id   NUMBER PRIMARY KEY,
    medicine_name VARCHAR2(50),
    price         NUMBER,
    quantity      NUMBER,
    expiry_date   DATE
);

CREATE TABLE bills (
    bill_id        NUMBER PRIMARY KEY,
    patient_id     NUMBER,
    bill_date      DATE,
    amount         NUMBER,
    payment_status VARCHAR2(20)
);

-- AUTO_INCREMENT ka Oracle tareeqa: SEQUENCE
CREATE SEQUENCE patient_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE doctor_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE appointment_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE medicine_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE bill_seq START WITH 1 INCREMENT BY 1;

-- Tables dekhna (SHOW TABLES ka Oracle tareeqa)
SELECT table_name FROM user_tables;

-- Table ki structure dekhna
DESC patients;


-- ============================================================
-- 2. DATA ENTRY -- INSERT (DML)
-- Oracle mein har row ke liye alag INSERT likhte hain.
-- ============================================================

INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Ali', 25, 'Male', '03001234567');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Sara', 30, 'Female', '03007654321');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Ahmed', 40, 'Male', '03111222333');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Hina', 22, 'Female', '03221234567');

INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Dr Khan', 'Heart', '03001111111', 2000);
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Dr Sara', 'Child Specialist', '03002222222', 1500);
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Dr Ahmed', 'Bone', '03003333333', 1800);

INSERT INTO appointments VALUES (appointment_seq.NEXTVAL, 1, 1, DATE '2026-12-05', 'Booked');
INSERT INTO appointments VALUES (appointment_seq.NEXTVAL, 2, 2, DATE '2026-12-06', 'Done');
INSERT INTO appointments VALUES (appointment_seq.NEXTVAL, 3, 1, DATE '2026-12-07', 'Booked');
INSERT INTO appointments VALUES (appointment_seq.NEXTVAL, 4, 3, DATE '2026-12-08', 'Cancelled');

INSERT INTO medicines VALUES (medicine_seq.NEXTVAL, 'Panadol', 20, 100, DATE '2027-06-30');
INSERT INTO medicines VALUES (medicine_seq.NEXTVAL, 'Syrup A', 150, 40, DATE '2027-08-31');
INSERT INTO medicines VALUES (medicine_seq.NEXTVAL, 'Tablet B', 50, 75, DATE '2027-09-30');

INSERT INTO bills VALUES (bill_seq.NEXTVAL, 1, DATE '2026-12-05', 2000, 'Paid');
INSERT INTO bills VALUES (bill_seq.NEXTVAL, 2, DATE '2026-12-06', 1500, 'Pending');
INSERT INTO bills VALUES (bill_seq.NEXTVAL, 3, DATE '2026-12-07', 2500, 'Paid');
INSERT INTO bills VALUES (bill_seq.NEXTVAL, 4, DATE '2026-12-08', 1800, 'Pending');

COMMIT;


-- ============================================================
-- 3. SELECT QUERIES -- DQL
-- ============================================================

SELECT * FROM patients;
SELECT * FROM doctors;
SELECT * FROM appointments;
SELECT * FROM medicines;
SELECT * FROM bills;

SELECT patient_name, age FROM patients;
SELECT * FROM patients WHERE age > 25;
SELECT * FROM doctors WHERE fee = 2000;
SELECT * FROM patients WHERE gender = 'Female';
SELECT * FROM patients WHERE age > 20 AND gender = 'Female';
SELECT * FROM patients WHERE patient_name LIKE 'A%';

SELECT * FROM patients ORDER BY age ASC;
SELECT * FROM doctors ORDER BY fee DESC;

-- LIMIT 2 ka Oracle tareeqa (Oracle 12c ya naya)
SELECT * FROM patients FETCH FIRST 2 ROWS ONLY;
-- Purane Oracle (11g) ke liye: SELECT * FROM patients WHERE ROWNUM <= 2;

SELECT DISTINCT gender FROM patients;

SELECT COUNT(*) FROM patients;
SELECT SUM(amount) FROM bills;
SELECT AVG(fee) FROM doctors;
SELECT MIN(price), MAX(price) FROM medicines;

SELECT payment_status, COUNT(*) FROM bills GROUP BY payment_status;


-- ============================================================
-- 4. UPDATE AUR DELETE -- DML
-- WHERE lagana zaroori hai, warna tamam records change ho jayenge.
-- ============================================================

UPDATE patients SET phone = '03009998888' WHERE patient_id = 1;

UPDATE doctors SET fee = 2200 WHERE doctor_id = 1;

UPDATE medicines SET quantity = 90 WHERE medicine_id = 1;

UPDATE appointments SET status = 'Done' WHERE appointment_id = 1;

DELETE FROM bills WHERE bill_id = 4;

COMMIT;


-- ============================================================
-- 5. JOIN QUERIES
-- ============================================================

-- Patient aur appointment
SELECT patients.patient_name, appointments.appointment_date, appointments.status
FROM patients
INNER JOIN appointments ON patients.patient_id = appointments.patient_id;

-- Doctor aur appointment
SELECT doctors.doctor_name, appointments.appointment_date, appointments.status
FROM doctors
INNER JOIN appointments ON doctors.doctor_id = appointments.doctor_id;

-- Patient aur bill
SELECT patients.patient_name, bills.amount, bills.payment_status
FROM patients
INNER JOIN bills ON patients.patient_id = bills.patient_id;

-- LEFT JOIN
SELECT patients.patient_name, appointments.appointment_date
FROM patients
LEFT JOIN appointments ON patients.patient_id = appointments.patient_id;


-- ============================================================
-- 6. MORE DDL QUERIES
-- ============================================================

ALTER TABLE patients ADD city VARCHAR2(50);

-- CHANGE ka Oracle tareeqa: RENAME COLUMN
ALTER TABLE patients RENAME COLUMN city TO address;

ALTER TABLE patients DROP COLUMN address;

RENAME medicines TO hospital_medicines;
RENAME hospital_medicines TO medicines;

-- Data clear karne ke liye (table rehti hai):
-- TRUNCATE TABLE medicines;

-- Table delete karne ke liye:
-- DROP TABLE medicines;


-- ============================================================
-- 7. TCL -- Transaction commands
-- Oracle mein START TRANSACTION nahi hota.
-- Transaction khud shuru ho jata hai, COMMIT se save hota hai.
-- ============================================================

UPDATE bills SET payment_status = 'Paid' WHERE bill_id = 2;
COMMIT;

UPDATE bills SET payment_status = 'Pending' WHERE bill_id = 1;
ROLLBACK;

UPDATE medicines SET quantity = 80 WHERE medicine_id = 1;
SAVEPOINT point1;
UPDATE medicines SET quantity = 30 WHERE medicine_id = 2;
ROLLBACK TO point1;
COMMIT;


-- ============================================================
-- 8. DCL -- User permissions
-- Is section ko admin (SYSTEM) account se run karein.
-- Oracle Live SQL par ye section run nahi hoga, sirf note kar lein.
-- ============================================================

CREATE USER hospital_user IDENTIFIED BY "MyPass123!";

GRANT CREATE SESSION TO hospital_user;
GRANT SELECT, INSERT, UPDATE ON patients TO hospital_user;
GRANT SELECT, INSERT, UPDATE ON doctors TO hospital_user;
GRANT SELECT, INSERT, UPDATE ON appointments TO hospital_user;
GRANT SELECT, INSERT, UPDATE ON medicines TO hospital_user;
GRANT SELECT, INSERT, UPDATE ON bills TO hospital_user;

-- SHOW GRANTS ka Oracle tareeqa
SELECT * FROM user_tab_privs;

REVOKE UPDATE ON patients FROM hospital_user;

-- User delete:
-- DROP USER hospital_user;


-- ============================================================
-- 9. HOSPITAL REPORTS
-- CURDATE() ka Oracle tareeqa: TRUNC(SYSDATE)
-- ============================================================

SELECT * FROM appointments WHERE appointment_date = TRUNC(SYSDATE);

SELECT * FROM appointments WHERE status = 'Booked';

SELECT * FROM bills WHERE payment_status = 'Paid';

SELECT SUM(amount) AS total_bill_amount FROM bills;

SELECT doctor_id, COUNT(*) AS total_appointments
FROM appointments
GROUP BY doctor_id;

SELECT * FROM medicines WHERE quantity < 50;


-- ============================================================
-- 10. SQL CATEGORIES -- Quick revision
-- DDL : CREATE, ALTER, DROP, TRUNCATE, RENAME
-- DML : INSERT, UPDATE, DELETE
-- DQL : SELECT, WHERE, ORDER BY, GROUP BY
-- DCL : CREATE USER, GRANT, REVOKE
-- TCL : COMMIT, ROLLBACK, SAVEPOINT
--
-- Practice: Naya patient add karein, appointment banayein,
-- bill enter karein aur JOIN query se patient ka record dekhein.
-- Sirf demo/fake patient data use karein.
-- ============================================================
