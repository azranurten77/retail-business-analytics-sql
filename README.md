# Retail Business Analytics with SQL

## 1. Project Overview

This project analyzes retail business performance using SQL Server. The main objective is to evaluate sales trends, product profitability, and customer purchasing behavior to identify business opportunities and support data-driven decision-making.

The database consists of four tables: Customers, Products, Orders, and OrderDetails.

For sales and profitability analyses, orders with Completed and Shipped statuses are treated as realized sales.

## 2. Business Questions

- How do sales and revenue change over time?
- Which product categories generate the highest revenue and profit?
- Which categories have the highest profit margins?
- Who are the highest-spending customers?
- What proportion of customers make repeat purchases?
- Which customers spend above the average?
- Which products sell best within each category?

## 3. Tools & Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL

## 4. Database Schema

The database includes four relational tables:

- **Customers:** Customer information
- **Products:** Product names, categories, prices, and costs
- **Orders:** Order dates, customer IDs, and order statuses
- **OrderDetails:** Product quantities and transaction prices

## 5. SQL Techniques

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- INNER JOIN
- Aggregate functions (SUM, COUNT, AVG)
- Common Table Expressions (CTEs)
- Subqueries and IN
- CASE WHEN
- Window functions (RANK, ROW_NUMBER)
- PARTITION BY

## 6. Key Business Findings

1. **Category Profitability:** Electronics generated the highest total profit (367.84), while Home achieved the highest profit margin (58.14%).

2. **Customer Concentration:** The top five customers generated approximately 60.3% of total revenue.

3. **Customer Retention:** Among customers with Completed or Shipped orders, 8 were repeat customers and 3 were one-time customers.

4. **Monthly Sales Performance:** Revenue decreased by approximately 78% from September to October 2025.

5. **Product Portfolio:** Electronics generated the highest total profit, while Accessories generated the lowest total profit among the five categories.

## 7. Business Recommendations

- Investigate the reasons behind the decline in October sales before making pricing or marketing decisions.
- Prioritize profitable product categories while considering both profit margins and total profit.
- Develop targeted retention strategies for high-value customers.
- Analyze the purchasing behavior of one-time customers to identify opportunities for repeat purchases.
- Diversify the customer base while maintaining relationships with existing high-value customers.

## 8. Limitations

- The dataset is small and used for portfolio and analytical practice.
- The analysis covers January to October 2025.
- Completed and Shipped orders are treated as realized sales.
- Customer segmentation thresholds are exploratory and illustrative.
- The observed trends do not establish causal relationships.

## 9. Project Structure

- `01_Sales_Analysis.sql`
- `02_Product_Profitability.sql`
- `03_Customer_Analysis.sql`
- `04_Advanced_SQL_Analysis.sql`
