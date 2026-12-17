PRODUCT DATA CLEANING REPORT:

Products table data findings:
1. There are 362 rows in products table. 
2. The products table has 12 products with same name, i.e it has 12 duplicate product name.
3. There are no NULL values in products name, category, retail price and cost price fields in the product table. But it shows 18 NULL values in "eco_certified" field.
5. There are no products with negative retail price and extreme retail prices.
6. There is a total of 5 different category in products tables with no inconsistent categories(i.e. no category with different spelling or cases).


Category                                             Issues found                                                    Description
Duplicate names                                      12                                                              Same product name more than once
NULL name/price
?
Missing critical fields
Logical errors
?
Negative or extreme retail price
Inconsistent categories
?
Same category in different spellings or cases
NULL cost price/category
?
Missing classification
TOTAL issues
?
 



Recommendation: The main issue in the products table is, it has the 12 duplicate product names out of 362 rows, with only 350 unique rows. 
Toomas needs to clean the 12 duplicate product names first to maintain the product catalog with accurate and unique product data. 
 

