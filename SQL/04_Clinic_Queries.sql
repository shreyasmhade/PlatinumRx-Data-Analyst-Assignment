-- ============================================================
-- PlatinumRx Assignment | Clinic Management System
-- File: 04_Clinic_Queries.sql
-- Description: Part B – Questions 1 to 5
-- ============================================================

-- ============================================================
-- Q1: Total Revenue by Sales Channel
-- ============================================================
SELECT
    sales_channel,
    COUNT(*)            AS total_transactions,
    SUM(amount)         AS total_revenue,
    ROUND(AVG(amount),2) AS avg_transaction_value
FROM clinic_sales
GROUP BY sales_channel
ORDER BY total_revenue DESC;

-- ============================================================
-- Q2: Total number of appointments per doctor
--     (only Completed appointments)
-- ============================================================
SELECT
    d.name             AS doctor_name,
    d.specialization,
    COUNT(a.appointment_id) AS total_appointments
FROM doctors d
LEFT JOIN appointments a
    ON d.doctor_id = a.doctor_id
    AND a.status   = 'Completed'
GROUP BY d.doctor_id, d.name, d.specialization
ORDER BY total_appointments DESC;

-- ============================================================
-- Q3: Monthly Profit / Loss  (Revenue - Expenses)
-- ============================================================
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(sale_date, '%Y-%m') AS month,
        SUM(amount)                     AS total_revenue
    FROM clinic_sales
    GROUP BY month
),
monthly_expenses AS (
    SELECT
        DATE_FORMAT(expense_date, '%Y-%m') AS month,
        SUM(amount)                        AS total_expenses
    FROM expenses
    GROUP BY month
)
SELECT
    COALESCE(r.month, e.month)     AS month,
    COALESCE(r.total_revenue,  0)  AS revenue,
    COALESCE(e.total_expenses, 0)  AS expenses,
    COALESCE(r.total_revenue, 0)
        - COALESCE(e.total_expenses, 0)    AS profit_or_loss,
    CASE
        WHEN COALESCE(r.total_revenue, 0)
             - COALESCE(e.total_expenses, 0) >= 0 THEN 'Profit'
        ELSE 'Loss'
    END AS status
FROM monthly_revenue  r
FULL OUTER JOIN monthly_expenses e ON r.month = e.month
-- Note: MySQL does not support FULL OUTER JOIN natively.
-- Replace with: LEFT JOIN ... UNION ALL RIGHT JOIN ... (see below)
ORDER BY month;

-- -------- MySQL-compatible version of Q3 --------
SELECT
    month,
    SUM(revenue)  AS revenue,
    SUM(expenses) AS expenses,
    SUM(revenue) - SUM(expenses) AS profit_or_loss,
    IF(SUM(revenue) - SUM(expenses) >= 0, 'Profit', 'Loss') AS status
FROM (
    SELECT DATE_FORMAT(sale_date, '%Y-%m') AS month, SUM(amount) AS revenue, 0 AS expenses
    FROM clinic_sales
    GROUP BY month

    UNION ALL

    SELECT DATE_FORMAT(expense_date, '%Y-%m') AS month, 0 AS revenue, SUM(amount) AS expenses
    FROM expenses
    GROUP BY month
) combined
GROUP BY month
ORDER BY month;

-- ============================================================
-- Q4: Patients who visited more than once
-- ============================================================
SELECT
    p.patient_id,
    p.name            AS patient_name,
    p.age,
    COUNT(a.appointment_id) AS visit_count
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
WHERE a.status = 'Completed'
GROUP BY p.patient_id, p.name, p.age
HAVING COUNT(a.appointment_id) > 1
ORDER BY visit_count DESC;

-- ============================================================
-- Q5: Doctor with highest revenue generated
-- ============================================================
SELECT
    d.name               AS doctor_name,
    d.specialization,
    SUM(cs.amount)       AS total_revenue_generated,
    COUNT(cs.sale_id)    AS total_sales
FROM doctors d
JOIN appointments a  ON d.doctor_id      = a.doctor_id
JOIN clinic_sales cs ON a.appointment_id = cs.appointment_id
GROUP BY d.doctor_id, d.name, d.specialization
ORDER BY total_revenue_generated DESC
LIMIT 1;
