
The 4 main queries for Toomas:
  
 -- Question: How many duplicates are there?
SELECT COUNT(*) - COUNT(DISTINCT invoice_id) AS extra_copies FROM sales;
 -- Question: Are there any empty values?
SELECT COUNT(*) FROM sales WHERE customer_id IS NULL;
 -- Question: What are the 10 largest sales?
SELECT sale_id, customer_id, total_price FROM sales ORDER BY total_price DESC LIMIT 10;
 -- Question:How many sales are 0 euros or less?
SELECT COUNT(*) AS zero_or_less_rows, COUNT(DISTINCT invoice_id) AS unique_invoices FROM sales WHERE total_price <= 0; 


Try it yourself queries:

--Query1
SELECT sale_id, total_price AS total
FROM sales
ORDER BY total_price
LIMIT 5;

--Query2
SELECT COUNT(*) AS tartu_customers
FROM customers
WHERE city = 'Tartu';

--Query3
SELECT COUNT(*) AS products,
       COUNT(distinct category) AS categories,
       COUNT(*) - COUNT(retail_price) AS price_missing
FROM products;
