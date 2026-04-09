-- ============================================================
-- PlatinumRx Assignment | Clinic Management System
-- File: 03_Clinic_Schema_Setup.sql
-- Description: Table creation + sample data insertion
-- ============================================================

DROP TABLE IF EXISTS expenses;
DROP TABLE IF EXISTS clinic_sales;
DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS doctors;
DROP TABLE IF EXISTS patients;

-- ------------------------------------------------------------
-- Table: patients
-- ------------------------------------------------------------
CREATE TABLE patients (
    patient_id      INT PRIMARY KEY,
    name            VARCHAR(100) NOT NULL,
    age             INT,
    gender          CHAR(1),
    phone           VARCHAR(20),
    registered_on   DATE
);

-- ------------------------------------------------------------
-- Table: doctors
-- ------------------------------------------------------------
CREATE TABLE doctors (
    doctor_id       INT PRIMARY KEY,
    name            VARCHAR(100) NOT NULL,
    specialization  VARCHAR(100),
    experience_yrs  INT
);

-- ------------------------------------------------------------
-- Table: appointments
-- ------------------------------------------------------------
CREATE TABLE appointments (
    appointment_id  INT PRIMARY KEY,
    patient_id      INT NOT NULL,
    doctor_id       INT NOT NULL,
    appointment_date DATE NOT NULL,
    status          VARCHAR(20),    -- Scheduled / Completed / Cancelled
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id)  REFERENCES doctors(doctor_id)
);

-- ------------------------------------------------------------
-- Table: clinic_sales  (revenue transactions)
-- ------------------------------------------------------------
CREATE TABLE clinic_sales (
    sale_id         INT PRIMARY KEY,
    appointment_id  INT,
    sale_date       DATE NOT NULL,
    amount          DECIMAL(10,2) NOT NULL,
    sales_channel   VARCHAR(50),   -- Online / Walk-in / Insurance / Referral
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- ------------------------------------------------------------
-- Table: expenses  (clinic operating costs)
-- ------------------------------------------------------------
CREATE TABLE expenses (
    expense_id      INT PRIMARY KEY,
    expense_date    DATE NOT NULL,
    category        VARCHAR(100),  -- Salary / Rent / Utilities / Supplies
    amount          DECIMAL(10,2) NOT NULL,
    description     VARCHAR(255)
);

-- ============================================================
-- SAMPLE DATA
-- ============================================================

INSERT INTO patients (patient_id, name, age, gender, phone, registered_on) VALUES
(1, 'Ramesh Kumar',   35, 'M', '9100000001', '2021-06-01'),
(2, 'Sunita Sharma',  28, 'F', '9100000002', '2021-07-15'),
(3, 'Anil Verma',     45, 'M', '9100000003', '2021-08-20'),
(4, 'Priya Nair',     32, 'F', '9100000004', '2021-09-10'),
(5, 'Deepak Gupta',   52, 'M', '9100000005', '2021-10-05');

INSERT INTO doctors (doctor_id, name, specialization, experience_yrs) VALUES
(1, 'Dr. Mehta',    'General Physician', 10),
(2, 'Dr. Kapoor',   'Dermatologist',      8),
(3, 'Dr. Iyer',     'Cardiologist',       15),
(4, 'Dr. Reddy',    'Orthopedic',         12);

INSERT INTO appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(101, 1, 1, '2021-10-10', 'Completed'),
(102, 2, 2, '2021-10-15', 'Completed'),
(103, 3, 3, '2021-11-02', 'Completed'),
(104, 4, 1, '2021-11-08', 'Completed'),
(105, 5, 4, '2021-11-14', 'Completed'),
(106, 1, 3, '2021-11-20', 'Completed'),
(107, 2, 4, '2021-12-01', 'Completed'),
(108, 3, 2, '2021-12-10', 'Completed'),
(109, 4, 3, '2021-12-15', 'Completed'),
(110, 5, 1, '2022-01-05', 'Scheduled');

INSERT INTO clinic_sales (sale_id, appointment_id, sale_date, amount, sales_channel) VALUES
(1001, 101, '2021-10-10',  800.00, 'Walk-in'),
(1002, 102, '2021-10-15', 1200.00, 'Online'),
(1003, 103, '2021-11-02', 2500.00, 'Insurance'),
(1004, 104, '2021-11-08',  700.00, 'Walk-in'),
(1005, 105, '2021-11-14', 1800.00, 'Referral'),
(1006, 106, '2021-11-20', 2200.00, 'Insurance'),
(1007, 107, '2021-12-01', 1500.00, 'Online'),
(1008, 108, '2021-12-10', 1100.00, 'Walk-in'),
(1009, 109, '2021-12-15', 3000.00, 'Insurance'),
(1010, NULL,'2021-10-22',  400.00, 'Online'),   -- direct sale, no appointment
(1011, NULL,'2021-11-28',  950.00, 'Walk-in'),
(1012, NULL,'2021-12-20', 1750.00, 'Referral');

INSERT INTO expenses (expense_id, expense_date, category, amount, description) VALUES
(1, '2021-10-31', 'Salary',    45000.00, 'Staff salaries October'),
(2, '2021-10-31', 'Rent',      15000.00, 'Clinic rent October'),
(3, '2021-10-31', 'Utilities',  3000.00, 'Electricity & water October'),
(4, '2021-10-31', 'Supplies',   2500.00, 'Medical supplies October'),
(5, '2021-11-30', 'Salary',    45000.00, 'Staff salaries November'),
(6, '2021-11-30', 'Rent',      15000.00, 'Clinic rent November'),
(7, '2021-11-30', 'Utilities',  3200.00, 'Electricity & water November'),
(8, '2021-11-30', 'Supplies',   4000.00, 'Medical supplies November'),
(9, '2021-12-31', 'Salary',    47000.00, 'Staff salaries December'),
(10,'2021-12-31', 'Rent',      15000.00, 'Clinic rent December'),
(11,'2021-12-31', 'Utilities',  3500.00, 'Electricity & water December'),
(12,'2021-12-31', 'Supplies',   3800.00, 'Medical supplies December');
