# PlatinumRx Data Analyst Assignment

## Overview
This repository contains solutions for the three-phase data analyst assignment covering SQL, Spreadsheets, and Python.

---

## Project Structure
```
PlatinumRx_Assignment/
│
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql     ← CREATE TABLE + INSERT for Hotel system
│   ├── 02_Hotel_Queries.sql          ← Part A: Questions 1–5
│   ├── 03_Clinic_Schema_Setup.sql    ← CREATE TABLE + INSERT for Clinic system
│   └── 04_Clinic_Queries.sql         ← Part B: Questions 1–5
│
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx          ← ticket + feedbacks data with formulas
│
├── Python/
│   ├── 01_Time_Converter.py          ← Convert minutes → "X hrs Y mins"
│   └── 02_Remove_Duplicates.py       ← Remove duplicate characters from string
│
└── README.md
```

---

## Phase 1 – SQL

### Hotel Management System (Part A)
| Q# | Question | Approach |
|----|----------|----------|
| Q1 | Last booked room | `WHERE booking_date = MAX(booking_date)` |
| Q2 | Billing in Nov 2021 | JOIN 3 tables + `quantity * rate`, filter by `'2021-11'` |
| Q3 | Bills > 1000 | `GROUP BY booking_id` + `HAVING SUM > 1000` |
| Q4 | Most/Least ordered item per month | `RANK()` window function over monthly qty |
| Q5 | 2nd Highest bill | `RANK()` window function, filter `WHERE bill_rank = 2` |

### Clinic Management System (Part B)
| Q# | Question | Approach |
|----|----------|----------|
| Q1 | Revenue by sales channel | `GROUP BY sales_channel + SUM(amount)` |
| Q2 | Appointments per doctor | `LEFT JOIN + GROUP BY doctor_id` |
| Q3 | Monthly Profit/Loss | CTE for revenue + CTE for expenses, UNION + subtract |
| Q4 | Patients who visited > once | `HAVING COUNT(appointment_id) > 1` |
| Q5 | Doctor with highest revenue | JOIN appointments → sales, `ORDER BY SUM DESC LIMIT 1` |

**Compatible with:** MySQL 8+, PostgreSQL 13+, MariaDB 10.4+

---

## Phase 2 – Spreadsheets

**File:** `Spreadsheets/Ticket_Analysis.xlsx`

### Sheets
| Sheet | Contents |
|-------|----------|
| `ticket` | Raw ticket data (15 rows) with ticket_id, outlet, category, created_at, closed_at, cms_id |
| `feedbacks` | Feedback data with formulas in cols F–H |
| `Analysis_Summary` | COUNTIFS summary by outlet |

### Formulas used
- **Q1 – ticket_created_at (col F):**  
  `=IFERROR(INDEX(ticket!$D$2:$D$1000, MATCH(B2, ticket!$F$2:$F$1000, 0)), "")`  
  Pulls `created_at` from ticket sheet using `cms_id` as the key.

- **Q2 – Same Day? (col G):**  
  `=IF(AND(F2<>"", I2<>""), INT(F2)=INT(I2), "")`  
  Compares the date-only part (integer portion) of created_at and closed_at.

- **Q2 – Same Hour? (col H):**  
  `=IF(AND(F2<>"", I2<>""), HOUR(F2)=HOUR(I2), "")`  
  Compares the hour extracted from both timestamps.

---

## Phase 3 – Python

### 01_Time_Converter.py
Converts integer minutes to a readable format.
```
Input:  130
Output: 2 hrs 10 mins
```
Logic: `hours = total // 60` | `mins = total % 60`

### 02_Remove_Duplicates.py
Removes duplicate characters while preserving first-occurrence order.
```
Input:  "programming"
Output: "progamin"
```
Logic: Iterate each char; append to result only if `char not in result`.

---

## Assumptions
1. All dates are in YYYY-MM-DD format; datetimes include HH:MM:SS.
2. SQL scripts use MySQL syntax (`DATE_FORMAT`, `IF`). For PostgreSQL, replace with `TO_CHAR` and `CASE WHEN`.
3. Sample data is representative; actual data may vary.
4. "Same day AND same hour" means the integer date parts match AND the HOUR() values match.
