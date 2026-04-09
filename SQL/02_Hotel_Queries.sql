-- ============================================================
-- PlatinumRx Assignment | Hotel Management System
-- File: 02_Hotel_Queries.sql
-- Description: Part A – Questions 1 to 5
-- ============================================================

-- ============================================================
-- Q1: Find the last booked room
--     (the room associated with the most recent booking_date)
-- ============================================================
SELECT
    b.booking_id,
    b.booking_date,
    r.room_number,
    r.room_type,
    u.name AS guest_name
FROM bookings b
JOIN rooms r ON b.room_id = r.room_id
JOIN users  u ON b.user_id = u.user_id
WHERE b.booking_date = (SELECT MAX(booking_date) FROM bookings);

-- ============================================================
-- Q2: Total billing in November 2021
--     (sum of quantity * rate for all line items in Nov 2021)
-- ============================================================
SELECT
    b.booking_id,
    u.name               AS guest_name,
    r.room_number,
    i.item_name,
    bc.quantity,
    bc.rate,
    (bc.quantity * bc.rate) AS line_total
FROM booking_commercials bc
JOIN bookings b ON bc.booking_id = b.booking_id
JOIN users    u ON b.user_id     = u.user_id
JOIN rooms    r ON b.room_id     = r.room_id
JOIN items    i ON bc.item_id    = i.item_id
WHERE DATE_FORMAT(bc.order_date, '%Y-%m') = '2021-11'   -- MySQL syntax
-- For PostgreSQL use: TO_CHAR(bc.order_date, 'YYYY-MM') = '2021-11'
ORDER BY b.booking_id, i.item_name;

-- Summary total for November 2021
SELECT
    SUM(bc.quantity * bc.rate) AS total_billing_nov_2021
FROM booking_commercials bc
WHERE DATE_FORMAT(bc.order_date, '%Y-%m') = '2021-11';

-- ============================================================
-- Q3: List bookings whose total bill exceeds 1000
-- ============================================================
SELECT
    bc.booking_id,
    u.name                      AS guest_name,
    SUM(bc.quantity * bc.rate)  AS total_bill
FROM booking_commercials bc
JOIN bookings b ON bc.booking_id = b.booking_id
JOIN users    u ON b.user_id     = u.user_id
GROUP BY bc.booking_id, u.name
HAVING SUM(bc.quantity * bc.rate) > 1000
ORDER BY total_bill DESC;

-- ============================================================
-- Q4: Most and Least ordered item per month
--     (based on total quantity ordered)
-- ============================================================
WITH monthly_item_qty AS (
    SELECT
        DATE_FORMAT(bc.order_date, '%Y-%m')  AS order_month,
        i.item_name,
        SUM(bc.quantity)                     AS total_qty
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    GROUP BY order_month, i.item_name
),
ranked AS (
    SELECT
        order_month,
        item_name,
        total_qty,
        RANK() OVER (PARTITION BY order_month ORDER BY total_qty DESC) AS rank_desc,
        RANK() OVER (PARTITION BY order_month ORDER BY total_qty ASC)  AS rank_asc
    FROM monthly_item_qty
)
SELECT
    order_month,
    MAX(CASE WHEN rank_desc = 1 THEN CONCAT(item_name, ' (', total_qty, ')') END) AS most_ordered,
    MAX(CASE WHEN rank_asc  = 1 THEN CONCAT(item_name, ' (', total_qty, ')') END) AS least_ordered
FROM ranked
GROUP BY order_month
ORDER BY order_month;

-- ============================================================
-- Q5: Booking with the 2nd highest total bill
-- ============================================================
WITH bill_totals AS (
    SELECT
        bc.booking_id,
        u.name                     AS guest_name,
        SUM(bc.quantity * bc.rate) AS total_bill,
        RANK() OVER (ORDER BY SUM(bc.quantity * bc.rate) DESC) AS bill_rank
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN users    u ON b.user_id     = u.user_id
    GROUP BY bc.booking_id, u.name
)
SELECT
    booking_id,
    guest_name,
    total_bill,
    bill_rank
FROM bill_totals
WHERE bill_rank = 2;
