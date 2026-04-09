#Q1: Last booked room for every user

SELECT user_id, room_no
FROM (
    SELECT user_id, room_no, booking_date,
           ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) AS rn
    FROM bookings
) t
WHERE rn = 1;


#Q2: Booking_id & total billing (Nov 2021)

SELECT bc.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(bc.bill_date) = 11
  AND YEAR(bc.bill_date) = 2021
GROUP BY bc.booking_id;


#Q3: Bills > 1000 (Oct 2021)

SELECT bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(bc.bill_date) = 10
  AND YEAR(bc.bill_date) = 2021
GROUP BY bc.bill_id
HAVING bill_amount > 1000;



#Q4: Most & least ordered item each month (2021)

WITH item_summary AS (
    SELECT MONTH(bc.bill_date) AS month,
           bc.item_id,
           SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY MONTH(bc.bill_date), bc.item_id
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) AS rnk_desc,
           RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) AS rnk_asc
    FROM item_summary
)
SELECT month, item_id, total_qty,
       CASE
           WHEN rnk_desc = 1 THEN 'Most Ordered'
           WHEN rnk_asc = 1 THEN 'Least Ordered'
       END AS category
FROM ranked
WHERE rnk_desc = 1 OR rnk_asc = 1;



#Q5: Customers with 2nd highest bill (each month)

WITH bill_data AS (
    SELECT MONTH(bc.bill_date) AS month,
           b.user_id,
           SUM(bc.item_quantity * i.item_rate) AS total_bill
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY MONTH(bc.bill_date), b.user_id
),
ranked AS (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY month ORDER BY total_bill DESC) AS rnk
    FROM bill_data
)
SELECT *
FROM ranked
WHERE rnk = 2;