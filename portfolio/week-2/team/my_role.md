PRODUCT DATA CLEANING REPORT:

Products table data findings:
1. There are 362 rows in products table. 
2. The products table has 12 products with same name, i.e. it has 12 duplicate product name.
3. There are no NULL values in products name, category, retail price and cost price fields in the product table. But it shows 18 NULL values in "eco_certified" field.
5. There are no products with negative retail price and extreme retail prices.
6. There is a total of 5 different category in products tables with no inconsistent categories(i.e. no category with different spelling or cases).

Major issues found:
There are 2 major issues found in the products table:
 1. 12 duplicate product name out of 362 products.
 2. 18 NULL values in eco_certified field.


Recommendation: The main issue in the products table is, it has the 12 duplicate product names out of 362 rows, with only 350 unique rows. 
Toomas needs to clean the 12 duplicate product names first to maintain the product catalog with accurate and unique product data. 

QUALITY CHECK:
1. Test copy has been created (not the production table).
2. Duplicates and NULLs identified.
3. The report contains concrete numbers

Please find the Sql queries and the result in the link below:
portfolio/week-2/team/week2_cleaning.sql
 
Other findings:
1. Missing values: 18 null values in eco_certified coulumn
2. Found some products in the products data table where the cost_price is higher than the retail_price.

