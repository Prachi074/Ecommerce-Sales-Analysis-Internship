# E-Commerce Sales Analysis | Excel, PostgreSQL and Power BI

An end-to-end data analytics project built during the **Data Analysis Internship at Primeor Solutions**. A raw e-commerce sales dataset was cleaned in Excel, analysed with SQL, and turned into an interactive Power BI dashboard and a business insights report.

## Project Overview

The dataset covers orders from **January 2011 to December 2014**. The goal was to clean the data, find what drives sales and profit, and give simple recommendations for the business.

| Item | Detail |
|---|---|
| Raw data | 51,325 rows, 21 columns |
| Clean data | 51,256 rows, 25,026 unique orders |
| Markets / Regions | 7 markets, 13 regions |
| Products | 3 categories, 17 sub-categories |

## Tools Used

- **Microsoft Excel:** Power Query, formulas, pivot tables and charts
- **PostgreSQL (pgAdmin):** 10 analysis queries
- **Power BI Desktop:** 3-page interactive dashboard with slicers and KPI cards

## Workflow

### Level 1: Data cleaning and Excel analysis

| Problem found | Rows | Action |
|---|---|---|
| Mixed or swapped date formats | 31K text dates, 20K swapped dates | Converted to one correct format |
| Duplicate rows | 54 | Removed |
| Missing customer name | 79 | Set to "Unknown" |
| Missing profit | 14 | Removed (no cost data available) |
| Extra spaces in product names | 48 | Trimmed |
| Sales equal to zero | 1 | Removed |

Excel analysis covers total sales, total profit, average discount, top 5 products, top 5 loss-making products, region-wise sales, and pivot charts.

### Level 2: SQL analysis

Ten queries on the cleaned data: top profitable products, top customers, region and market revenue, category profit, discount analysis, negative-profit orders, monthly trend, top sub-categories and ship mode usage.

### Level 3: Power BI dashboard

| Page | What it shows |
|---|---|
| Executive Overview | Total Sales, Total Profit, Total Orders, Average Discount |
| Sales Analysis | Sales by region, sales by market, category performance, monthly sales trend |
| Product and Customer Insights | Top products, top customers, segment analysis, profit by sub-category |

Slicers for Year, Region, Category and Segment work on every page.

## Dashboard Preview

![Executive Overview](page1_executive_overview.png)
![Sales Analysis](page2_sales_analysis.png)
![Product and Customer Insights](page3_product_customer_insights.png)

## Key Insights

- **Total Sales 12.63M**, **Total Profit 1.47M**, **Average Discount 14.3%**.
- Sales almost doubled from 2.26M (2011) to 4.29M (2014), but the profit margin stayed flat at about 11% to 12%.
- **APAC** is the top market (3.58M), and **Central** is the top region (2.82M).
- **Technology** is the strongest category for profit (663K). **Furniture** has the lowest margin (7.0%).
- Order lines with a discount of **30% or more** (about 21% of all lines) have a combined profit of about **-813K**, while lines below 30% earn a **20.9% margin**.
- The **Tables** sub-category is the 8th largest by sales but has a margin of **-8.5%**.
- **Southeast Asia** (2% margin) and **EMEA** (5% margin) are the lowest-margin regions.
- **Standard Class** is used for about 60% of order lines.

## Recommendations

1. Review discounts of 30% or more, especially on Furniture.
2. Check price and cost of Tables and the Cubify 3D printers.
3. Protect and grow APAC, EU, US and the Central region.
4. Check pricing and discounts in Southeast Asia and EMEA.

## Limitations

- The dataset has no product cost column, so rows with missing profit could not be filled.
- The link between high discount and loss shows a pattern, not a proven cause.
- The data covers 2011 to 2014 only.

## Author

**Prachi Vaishkiyar**, Aspiring Data Analyst

Project completed as part of the Data Analysis Internship at Primeor Solutions.
