-- ===========================================================================================================
-- Task- 1 Importing Data
-- ===========================================================================================================

DROP TABLE IF EXISTS ecommerce_data;

CREATE TABLE ecommerce_data
(  
	order_id VARCHAR(30),
    order_date DATE,
	ship_date DATE,
	ship_mode VARCHAR(20),
	customer_name VARCHAR(50),
	segment VARCHAR(50),
	state VARCHAR(50),
	country VARCHAR(50),
	market VARCHAR(10),
	region VARCHAR(30),
	product_id VARCHAR(50),
	category VARCHAR(50),
	sub_category VARCHAR(30),
	product_name VARCHAR(200),
	sales INT,
	quantity INT,
	discount DECIMAL(5,2),
	profit DECIMAL(10,2),
	shipping_cost DECIMAL(10,2),
	order_priority VARCHAR(30),
	year INT

);

SELECT * FROM ecommerce_data;

-- ===========================================================================================================
-- Task- 2 SQL Queries
-- ===========================================================================================================

--1. Top 10 Profitable Products
SELECT product_name, sum(profit) as profit
FROM ecommerce_data
GROUP BY product_name
ORDER BY profit DESC
LIMIT 10;

--INSIGTH:
--Canon imageCLASS 2200 Advanced Copier is the most profitable product with about 25.1k ,
--well ahead of Cisco Smart Phone,Full Size (17.2k).


--2. Top 10 Customers by Sales
SELECT customer_name, sum(sales) AS total_sales
FROM ecommerce_data
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

--Insigth:
--Tom Ashbrook is the top customer with about 40.5K in sales, followed by Tamara Chand (37.5K) and Greg Tran (35.6K).


--3. Region Wise Total Sales
SELECT region,SUM(sales) AS total_sales
FROM ecommerce_data
GROUP BY region
ORDER BY total_sales DESC;

--INSIGTH:
--Central is the top region with about 2.82M in sales, followed by South 1.60M and North 1.25M, 
--while Canada is the lowest with 66k.


--4. Category Wise Average Profit
SELECT category, ROUND(AVG(profit),2) AS avg_profit
FROM ecommerce_data
GROUP BY category
ORDER BY avg_profit DESC;

--INSIGHTS:
--Office Supplies has the least profitable category(16.58 per order line),
--while Technology has the highest profit(65.46).


--5. Highest Discount Category
SELECT category,ROUND(AVG(discount),2) AS highest_discount
FROM ecommerce_data
GROUP BY category
ORDER BY highest_discount DESC
LIMIT 1;

--insigth:
--Furniture has the highest average discount at about 0.17 (17%).


--6.Orders with Negative Profits
SELECT order_id,profit
FROM ecommerce_data
WHERE profit < 0
ORDER BY profit ASC;


-- Insight: 
--There are 12,5k order lines with negative profit, and the biggest single loss is about -6.6K (order CA-2013-108196).

--7. Monthly Sales Trend
SELECT TO_CHAR(order_date, 'YYYY-MM') AS month, SUM(sales) AS total_sales
FROM ecommerce_data
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY month;

--INSIGTH:
--Monthly sales grew from about 98K in Jan 2011 to about 503K in Dec 2014, peaking at about 555K in Nov 2014.


--8. Market Wise Revenue Analysis
SELECT market, SUM(sales) AS revenue
FROM ecommerce_data
GROUP BY market
ORDER BY revenue DESC;

--INSIGHT:
--APAC market genrates highest revenue with about 3.58M in sales (around 28% of total),
--followed by EU with 2.94M. 


--9. Top Performing Sub-Categories
SELECT sub_category,SUM(sales) AS top_sales
FROM ecommerce_data
GROUP BY sub_category
ORDER BY top_sales DESC
LIMIT 10; 

--INSIGTH:
--Phones leads all sub-categories with about 1.71M in sales, while Copiers, 
--Chairs and Bookcases are close behind at roughly 1.46M to 1.51M each.


--10. Ship Mode Usage Analysis
SELECT ship_mode,COUNT(ship_mode) AS usages
FROM ecommerce_data
GROUP BY ship_mode
ORDER BY usages DESC;

--INSIGTH:
--Standard class is the most used ship mode with 30,755 order lines (60% of total),
--while same day is the least used at only about 5%.



