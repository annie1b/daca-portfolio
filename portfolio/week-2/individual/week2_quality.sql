--Query to find the copies, missing emails and wrong dates in the Urbanstyle database

SELECT 
(SELECT COUNT(*) - COUNT(distinct invoice_id) FROM sales) AS copies,
(SELECT COUNT(*) FROM customers where email is NULL) AS customers,
(SELECT COUNT(*) AS bad_dates FROM sales WHERE sale_date < '2020-01-01' or sale_date > '2025-02-28') AS wrong_dates;
