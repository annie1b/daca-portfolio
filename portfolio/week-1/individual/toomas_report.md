Toomas Kask Data Quality Report - Week 1
- Our table has 15,234 rows, and 5,116 of them are duplicates.
- 1,487 sales rows have no customer.
- The largest sale was 2,170.40 euros and it is in the table 2 times.
- 305 sales rows are 0 euros or less; these are refunds.

Query 1
-- Question: How many duplicates are there?
Query: SELECT COUNT(*) - COUNT(DISTINCT invoice_id) AS extra_copies FROM sales;
Result: 5,116
What it tell Toomas: Shows 5,116 duplicate rows in the sales table that need filtering before reporting revenue.

Query 2
-- Question: Are there any empty values?
Query: SELECT COUNT(*) FROM sales WHERE customer_id IS NULL;
Result: 1,487
What it tell Toomas: 1,487 sales transactions do not have a customer ID associated with them (guest purchases).

Query 3
-- Question: What are the 10 largest sales?
Query: SELECT sale_id, customer_id, total_price FROM sales ORDER BY total_price DESC LIMIT 10;
Result: Top price is 2,170.40 euros (appears in the first 2 rows).
What it tell Toomas: The largest transaction amount is 2,170.40 euros, recorded across two distinct sale records.

 Query 4
-- Question:How many sales are 0 euros or less?
Query: SELECT COUNT(*) AS zero_or_less_rows, COUNT(DISTINCT invoice_id) AS unique_invoices FROM sales WHERE total_price <= 0;
Result: 305 rows and 302 invoices.
What it tell Toomas: There are 305 zero/negative transaction rows across 302 unique invoices, representing refunds or adjustments.

Reflection Answers:

1. Surprise:
When looking at real data for the first time, I was surprised by how messy raw business records can be. Seeing over 5,000 duplicate rows and nearly 1,500 missing customer IDs showed me that real-world analysis requires careful data hygiene before drawing any business conclusions.
   
2. COUNT(*) vs COUNT(DISTINCT): 
COUNT(*) counts every individual database row, whereas COUNT(DISTINCT invoice_id) counts only unique invoice numbers. This distinction is important because relying solely on row counts would overstate transaction volume and skew revenue reporting, whereas comparing both reveals data duplication and multi-line invoice structures.

3. Application:
I used WHERE and COUNT during my practice queries to filter missing customer records and count distinct city values in the customers table. Applying these clauses helped me narrow down messy subsets and calculate precise data quality metrics quickly.


Final Presentation Pick
-- Selected Query4:
SELECT COUNT(*) AS zero_or_less_rows, COUNT(DISTINCT invoice_id) AS unique_invoices FROM sales WHERE total_price <= 0;
Reason: I choose Query 4 because it demonstrates both row filtering (WHERE total_price <= 0) and dual counting (COUNT(*) vs COUNT(DISTINCT)). Showing how 305 zero-amount rows correspond to 302 distinct invoices highlights key refund anomalies that directly impact revenue accuracy.

