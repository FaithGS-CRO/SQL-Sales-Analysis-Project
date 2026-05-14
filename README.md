# SQL-Sales-Analysis-Project
## This project analyzes an online retail store sales transaction data using SQL 

#### The objective of the project is to practice:
- SQL querying
- Data cleaning
- KPI generation
- Sales analysis
- Business reporting
---

## Tools Used
- MySQL
- MySQL Workbench
---

## Dataset Information

The dataset contains the following columns:

| Column Name | Description |
|---|---|
| InvoiceNo | Invoice number |
| StockCode | Product code |
| Description | Product description |
| Quantity | Quantity sold |
| InvoiceDate | Date and time of transaction |
| UnitPrice | Price per unit |
| CustomerID | Unique customer ID |
| Country | Customer country |

---

## SQL Skills Practiced
- SELECT statements
- WHERE filtering
- GROUP BY
- ORDER BY
- Aggregate functions
- Revenue calculations
- Date functions
- Aliases using AS

## KPIs Generated
- Total Revenue
- Total Orders
- Top Customers
- Total Units Sold
- Revenue by Country
- Best Selling Products
- order date range
- Average Transaction Value
---

## Example of query

### q1 Sales by Country to show where most sales come from  
```sql
     SELECT Country,
         SUM(Quantity*UnitPrice) AS sale_revenue
         FROM projectonliners
         GROUP BY Country
         ORDER BY Country DESC;
```
### q2 most expesive item sold
```sql
SELECT Description, UnitPrice, Quantity, CustomerID
FROM projectonliners
GROUP BY Description, UnitPrice, Quantity, CustomerID
ORDER BY UnitPrice DESC;
```
---

## Key insights from analysis

The United Kingdom recorded the highest sales, indicating strong market demand in that region. As a result, additional resources such as advertising and customer awareness campaigns should be focused there to further strengthen performance.
The RUSTIS SEVENTEEN DRAWER SIDEBOARD was the most expensive item sold, with only one unit purchased. This suggests that high-value products have limited but significant demand. To encourage more sales of premium items, incentives such as free delivery, free installation, or complimentary gifts could be introduced to attract more customers.
Although high-cost items may sell less frequently, the profit from a single premium product can potentially offset the revenue generated from multiple lower-priced items, making luxury product sales strategically important.

---

## Conclusion
-This project demonstrates how SQL can be used for real-world retail data analysis using MySQL.

-By working with sales transaction data, I was able to:
- Clean and structure raw data
- Write SQL queries to generate key business insights
- Analyze revenue, customers, and product performance
- Group and aggregate data for meaningful reporting

---
###  Final Outcome
This project helped strengthen my SQL skills and improved my ability to extract business insights from raw data, which is essential for a data analyst role.
