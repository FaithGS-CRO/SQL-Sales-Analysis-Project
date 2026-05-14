USE project_online_retail_store;

-- view date and time column
SELECT InvoiceDate
 FROM projectonliners;

-- Sales by Hour to identify the peak Hour
SELECT HOUR(InvoiceDate) AS sales_hour,
       SUM(Quantity * UnitPrice) AS Revenue
       FROM projectonliners
       GROUP BY HOUR (InvoiceDate)
     ORDER BY sales_hour;
     
-- result came out as Null, column format is not date format

-- Sales By Country to show the where most sales come from  
     SELECT Country,
         SUM(Quantity*UnitPrice) AS sale_revenue
         FROM projectonliners
         GROUP BY Country
         ORDER BY Country DESC;
         
-- Sales By product to show the highest selling product
SELECT StockCode, Description,
       SUM(Quantity) AS total_sales
FROM projectonliners
GROUP BY Stockcode, Description
ORDER BY total_sales DESC;

-- Top customers to identify top customer
SELECT CustomerID, Country,
       SUM(Quantity*UnitPrice) AS total_revenue
FROM projectonliners
GROUP BY CustomerID, Country
ORDER BY total_revenue DESC; 

-- Total Items sold to show demand and volume
SELECT SUM(Quantity) AS total_items_sold
FROM projectonliners;

-- most expesive item sold by which customer
SELECT Description, UnitPrice, Quantity, CustomerID
FROM projectonliners
GROUP BY Description, UnitPrice, Quantity, CustomerID
ORDER BY UnitPrice DESC;

-- Total revenue 
SELECT SUM(UnitPrice * Quantity) AS total_revenue
FROM projectonliners;

-- order date range
SELECT MAX(InvoiceDate), MIN(InvoiceDate) FROM projectonliners;

-- num of items that where purchased
SELECT COUNT(InvoiceNo)
FROM projectonliners;




