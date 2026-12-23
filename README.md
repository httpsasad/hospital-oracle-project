# Hospital Management System — Oracle SQL Project

Simple SQL project, sirf 5 tables, har table mein 5 attributes.
XAMPP/MySQL version ko Oracle mein convert kiya gaya hai.

## Tables
Patients, Doctors, Appointments, Medicines, Bills

## Topics
DDL • DML • DQL • DCL • TCL • JOIN

## Files
- `Hospital_SQL_Oracle_5_Tables.sql` — Asal Oracle project file.
  Oracle Live SQL (livesql.oracle.com) ya Oracle SQL Developer mein
  khol kar queries order se run karein, output wahin milega.
- `app.py` — Python version, output dekhne ke liye.
  Run: `python app.py`
  Program tables banata hai, sample data dalta hai, tamam queries
  run karke output dikhata hai. Akhir mein apni query type kar sakte
  hain, output foran milega.
- `sample_output.txt` — Program ka ready output.

## XAMPP/MySQL se Oracle mein farq
| MySQL (XAMPP) | Oracle |
|---|---|
| CREATE DATABASE / USE | Nahi hota, tables schema mein banti hain |
| AUTO_INCREMENT | SEQUENCE (patient_seq.NEXTVAL) |
| VARCHAR / INT | VARCHAR2 / NUMBER |
| Ek INSERT, kai rows | Har row ke liye alag INSERT |
| '2026-12-05' | DATE '2026-12-05' |
| LIMIT 2 | FETCH FIRST 2 ROWS ONLY |
| CURDATE() | TRUNC(SYSDATE) |
| SHOW TABLES | SELECT table_name FROM user_tables |
| START TRANSACTION | Nahi hota, transaction khud shuru hota hai |
| CHANGE column | RENAME COLUMN |

## Notes
- Queries isi order mein run karein: tables, INSERT, phir baqi.
- INSERT section ek hi baar run karein, warna data duplicate hoga.
- DCL section (CREATE USER / GRANT) sirf admin account se chalta hai,
  Oracle Live SQL par run nahi hoga.
- Sirf demo/fake patient data use karein.

## Practice
Naya patient add karein, appointment banayein, bill enter karein
aur JOIN query se patient ka record dekhein.
