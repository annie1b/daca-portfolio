My ROLE B: Customer data 
TASK:
Toomas wants to know which customers are in UrbanStyle's database. Investigate customers: how many customers are there? Which cities are represented? Are there any duplicate emails? When did customers register?

Summary:
In the customers table, we have a total of 3150 customers with no missing customer_id. There are 54 cities represented which includes Tallinn, Tartu, Parnu and many more. Also, there are duplicate cities in the table even after using the Distinct keyword. The customers have registered from 02-Jan-2020 to 27-Feb-2025. The table has 380 missing emails from customers as well.


-- How many customers are there in total?
SELECT COUNT(*) AS customer_count FROM customers;

-- Which columns and data are in the table?
SELECT * FROM customers LIMIT 10;

-- Which cities are represented?
SELECT DISTINCT city FROM customers;

-- Tallinn customers, sorted by name
SELECT * FROM customers
WHERE city = 'Tallinn'
ORDER BY last_name ASC
LIMIT 15;

-- Earliest and most recent registration
SELECT MIN(registration_date) AS earliest,
       MAX(registration_date) AS latest
FROM customers;

-- How many customers are missing a first name?
SELECT COUNT(*) - COUNT(first_name) AS missing_first_names
FROM customers;

-- How many customers are missing an email?
SELECT COUNT(*) - COUNT(email) AS missing_emails
FROM customers;

