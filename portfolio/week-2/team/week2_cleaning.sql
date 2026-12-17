--Step 1. Create a test copy:
CREATE TABLE products_test AS SELECT * FROM products;
SELECT COUNT(*) AS row_count FROM products_test;
Result: 362 rows.

  
--Step 2. Find duplicates — are there repeated product names?
SELECT product_name, COUNT(*) AS copy_count
FROM products_test
GROUP BY product_name
HAVING COUNT(*) > 1
ORDER BY copy_count DESC;
Result: 12 duplicate product names.

  
--Step 3. Find NULL values in critical fields:
SELECT
    COUNT(*) FILTER (WHERE product_name IS NULL OR product_name = '') AS null_name,
    COUNT(*) FILTER (WHERE category IS NULL OR category = '') AS null_category,
    COUNT(*) FILTER (WHERE retail_price IS NULL) AS null_retail_price,
    COUNT(*) FILTER (WHERE cost_price IS NULL) AS null_cost_price
FROM products_test;

SELECT product_id, product_name, eco_certified
FROM products_test
where eco_certified is null;
Result: 0 NULL name, 0 NULL category, 0 NULL retail price, 0 NULL cost price, 18 NULL eco_certified.


--Step 4. Check for logical errors — are there unrealistic prices?
-- Are there negative prices?
SELECT COUNT(*) AS negative_price
FROM products_test
WHERE retail_price < 0;

-- Are there extreme prices (> €1,000)?
SELECT product_name, retail_price
FROM products_test
WHERE retail_price > 1000
ORDER BY retail_price DESC;
Result: 0  negative retail prices, 0 extreme retail prices.

--Step 5. Check category consistency:
SELECT category, COUNT(*) AS count
FROM products_test
GROUP BY category
ORDER BY category;

Result: 5 different category values
