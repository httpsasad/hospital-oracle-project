"""
Hospital Management System - Oracle SQL Project
5 Tables: patients, doctors, appointments, medicines, bills
Topics: DDL, DML, DQL, DCL, TCL, JOIN

Run:  python app.py
- Ye program tables banata hai, sample data dalta hai,
  phir tamam queries run karke output dikhata hai.
- Apni query chalani ho to neeche YOUR_QUERY mein likh dein,
  ya program ke akhir mein query type karein.

Note: Oracle wali asal file Hospital_SQL_Oracle_5_Tables.sql hai,
usko Oracle Live SQL / SQL Developer mein run karein.
Ye Python version sirf output dekhne / practice ke liye hai
(andar SQLite hai, SQL taqreeban waisa hi hai).
"""
import sqlite3

# Apni query yahan likh sakte hain, masalan:
# YOUR_QUERY = "SELECT * FROM patients WHERE age > 25"
YOUR_QUERY = ""

conn = sqlite3.connect(":memory:")
cur = conn.cursor()


def run(title, query):
    print("\n" + "=" * 60)
    print(title)
    print("-" * 60)
    print(query.strip())
    cur.execute(query)
    if cur.description:
        cols = [d[0] for d in cur.description]
        rows = cur.fetchall()
        print("\nOUTPUT:")
        print(" | ".join(cols))
        for row in rows:
            print(" | ".join(str(x) for x in row))
        print(f"({len(rows)} rows)")
    else:
        print(f"\nOK - {cur.rowcount} row(s) affected")


# ---------- 1. DDL: Tables banana ----------
cur.executescript("""
CREATE TABLE patients (
    patient_id INTEGER PRIMARY KEY AUTOINCREMENT,
    patient_name VARCHAR(50), age INTEGER,
    gender VARCHAR(10), phone VARCHAR(20)
);
CREATE TABLE doctors (
    doctor_id INTEGER PRIMARY KEY AUTOINCREMENT,
    doctor_name VARCHAR(50), specialization VARCHAR(50),
    phone VARCHAR(20), fee INTEGER
);
CREATE TABLE appointments (
    appointment_id INTEGER PRIMARY KEY AUTOINCREMENT,
    patient_id INTEGER, doctor_id INTEGER,
    appointment_date DATE, status VARCHAR(20)
);
CREATE TABLE medicines (
    medicine_id INTEGER PRIMARY KEY AUTOINCREMENT,
    medicine_name VARCHAR(50), price INTEGER,
    quantity INTEGER, expiry_date DATE
);
CREATE TABLE bills (
    bill_id INTEGER PRIMARY KEY AUTOINCREMENT,
    patient_id INTEGER, bill_date DATE,
    amount INTEGER, payment_status VARCHAR(20)
);
""")
print("5 tables ban gayi: patients, doctors, appointments, medicines, bills")

# ---------- 2. DML: Data entry ----------
cur.executescript("""
INSERT INTO patients (patient_name, age, gender, phone) VALUES
 ('Ali',25,'Male','03001234567'), ('Sara',30,'Female','03007654321'),
 ('Ahmed',40,'Male','03111222333'), ('Hina',22,'Female','03221234567');
INSERT INTO doctors (doctor_name, specialization, phone, fee) VALUES
 ('Dr Khan','Heart','03001111111',2000),
 ('Dr Sara','Child Specialist','03002222222',1500),
 ('Dr Ahmed','Bone','03003333333',1800);
INSERT INTO appointments (patient_id, doctor_id, appointment_date, status) VALUES
 (1,1,'2026-12-05','Booked'), (2,2,'2026-12-06','Done'),
 (3,1,'2026-12-07','Booked'), (4,3,'2026-12-08','Cancelled');
INSERT INTO medicines (medicine_name, price, quantity, expiry_date) VALUES
 ('Panadol',20,100,'2027-06-30'), ('Syrup A',150,40,'2027-08-31'),
 ('Tablet B',50,75,'2027-09-30');
INSERT INTO bills (patient_id, bill_date, amount, payment_status) VALUES
 (1,'2026-12-05',2000,'Paid'), (2,'2026-12-06',1500,'Pending'),
 (3,'2026-12-07',2500,'Paid'), (4,'2026-12-08',1800,'Pending');
""")
conn.commit()
print("Sample data insert ho gaya.")

# ---------- 3. DQL: SELECT queries ----------
run("DQL - Tamam patients", "SELECT * FROM patients")
run("DQL - Tamam doctors", "SELECT * FROM doctors")
run("DQL - Age 25 se zyada", "SELECT * FROM patients WHERE age > 25")
run("DQL - Female patients", "SELECT * FROM patients WHERE gender = 'Female'")
run("DQL - Naam A se shuru", "SELECT * FROM patients WHERE patient_name LIKE 'A%'")
run("DQL - Age ke hisaab se order", "SELECT * FROM patients ORDER BY age ASC")
run("DQL - Fee zyada se kam", "SELECT * FROM doctors ORDER BY fee DESC")
run("DQL - Sirf pehle 2 patients", "SELECT * FROM patients LIMIT 2")
run("DQL - Total patients", "SELECT COUNT(*) AS total_patients FROM patients")
run("DQL - Total bill amount", "SELECT SUM(amount) AS total_amount FROM bills")
run("DQL - Average doctor fee", "SELECT AVG(fee) AS avg_fee FROM doctors")
run("DQL - Medicine min/max price", "SELECT MIN(price) AS min_price, MAX(price) AS max_price FROM medicines")
run("DQL - Payment status count",
    "SELECT payment_status, COUNT(*) AS total FROM bills GROUP BY payment_status")

# ---------- 4. DML: UPDATE aur DELETE ----------
run("DML - Patient phone update",
    "UPDATE patients SET phone = '03009998888' WHERE patient_id = 1")
run("DML - Doctor fee update",
    "UPDATE doctors SET fee = 2200 WHERE doctor_id = 1")
run("DML - Bill delete", "DELETE FROM bills WHERE bill_id = 4")
conn.commit()
run("DQL - Update ke baad patients", "SELECT * FROM patients")

# ---------- 5. JOIN queries ----------
run("JOIN - Patient aur appointment", """
SELECT patients.patient_name, appointments.appointment_date, appointments.status
FROM patients
INNER JOIN appointments ON patients.patient_id = appointments.patient_id""")
run("JOIN - Doctor aur appointment", """
SELECT doctors.doctor_name, appointments.appointment_date, appointments.status
FROM doctors
INNER JOIN appointments ON doctors.doctor_id = appointments.doctor_id""")
run("JOIN - Patient aur bill", """
SELECT patients.patient_name, bills.amount, bills.payment_status
FROM patients
INNER JOIN bills ON patients.patient_id = bills.patient_id""")
run("LEFT JOIN - Patient aur appointment date", """
SELECT patients.patient_name, appointments.appointment_date
FROM patients
LEFT JOIN appointments ON patients.patient_id = appointments.patient_id""")

# ---------- 6. Reports ----------
run("Report - Booked appointments",
    "SELECT * FROM appointments WHERE status = 'Booked'")
run("Report - Paid bills", "SELECT * FROM bills WHERE payment_status = 'Paid'")
run("Report - Har doctor ki appointments", """
SELECT doctor_id, COUNT(*) AS total_appointments
FROM appointments GROUP BY doctor_id""")
run("Report - Kam quantity wali medicines",
    "SELECT * FROM medicines WHERE quantity < 50")

# ---------- 7. Apni query ----------
if YOUR_QUERY.strip():
    run("YOUR QUERY", YOUR_QUERY)

print("\n" + "=" * 60)
print("Project complete. Oracle ke liye Hospital_SQL_Oracle_5_Tables.sql")
print("ko Oracle Live SQL / SQL Developer mein run karein.")
print("Apni query chalane ke liye app.py mein YOUR_QUERY likh dein.")

# Interactive mode: terminal mein query likhein, output milega
try:
    while True:
        q = input("\nApni SQL query likhein (band karne ke liye exit): ").strip()
        if q.lower() in ("exit", "quit", ""):
            break
        try:
            run("YOUR QUERY", q.rstrip(";"))
            conn.commit()
        except Exception as e:
            print("Error:", e)
except EOFError:
    pass
