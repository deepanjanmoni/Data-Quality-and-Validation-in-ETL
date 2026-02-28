--Answer1--
Data Quality refers to how fit the data is for its intended use. Data cleaning fixes errors after they appear. Data quality includes preventing those errors through validation rules, schema enforcement.
--Answer2--
If data quality is poor then metrics are distorted, trends are misleading, comparisons are unreliable, decisions are compromised.
--Answer3--
Duplicate data occurs when multiple rows represent the same real-world entity within a dataset. It is caused due to multiple data sources, faulty joins, manual data entry errors.
--Answer4--
Exact duplicates: All columns in the records are completely identical.
Partial Duplicates: Only key business fields match, while other columns differ.
Fuzzy Duplicates: Records refer to the same entity but with slight variations in values.
--Answer5-
Data validation should be performed during the transformation stage of an ETL pipeline rather than only after loading because transformation is where data is structured, standardized, and business logic is applied.
--Answer6--
Business Rule Integrity refers to custom validation rules defined by business logic, beyond basic data types and constraints. Example: Joining Date< Exit Date
--Answer7--
select Customer_ID, Product_ID, Txn_Date, Txn_Amount, count(*) AS duplicate_count from Sales_Transactions group by  Customer_ID, Product_ID, Txn_Date, Txn_Amount having COUNT(*) > 1;
--Answer8--
select distinct s.Customer_ID from Sales_Transactions as s left join Customers_Master as c on s.Customer_ID = c.CustomerID where c.CustomerID is null;