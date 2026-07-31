# E-Commerce Sales Performance Dashboard

## Project Overview

This project presents an interactive E-Commerce Sales Performance Dashboard developed using Power BI, SQL, and Microsoft Excel.

The dashboard helps analyse overall sales performance, quarterly sales, product sales, product categories, customer reviews, and monthly and weekly sales trends.

## Dashboard Preview

![E-Commerce Sales Dashboard](Dashboard.png)

## Tools and Technologies

- Microsoft Power BI
- Microsoft Excel
- SQL
- Power Query
- DAX

## Project Objectives

The main objectives of this project are:

- Analyse Year-to-Date sales performance
- Analyse Quarter-to-Date sales
- Track the total number of products sold
- Analyse customer reviews
- Compare sales across product categories
- Identify top-performing products
- Analyse monthly and weekly sales trends
- Provide interactive filters for detailed analysis

## Key Performance Indicators

The dashboard contains the following KPIs:

- YTD Sales: ₹30 Million
- QTD Sales: ₹7 Million
- YTD Products Sold: 5,057
- YTD Reviews: 126 Million

## Dashboard Features

### Sales Analysis

- Sales by month
- Sales by week
- YTD sales by product category
- QTD sales by product category
- Product category contribution percentage
- YTD sales by product description
- Product sales ranking

### Interactive Filters

The dashboard includes filters for:

- Product Category
- Quarter

## Data Processing

The following steps were performed during this project:

1. Collected and organised the sales data in Microsoft Excel.
2. Used SQL queries to explore, filter, aggregate, and validate the data.
3. Imported the dataset into Power BI.
4. Cleaned and transformed the data using Power Query.
5. Created calculated columns and measures using DAX.
6. Designed an interactive dashboard for sales performance analysis.

## Important DAX Measures

```DAX
YTD Sales =
TOTALYTD(
    SUM(Sales[Price_Rupees]),
    Sales[Order_Date]
)

YTD Products Sold =
TOTALYTD(
    SUM(Sales[Shipped]),
    Sales[Order_Date]
)

YTD Reviews =
TOTALYTD(
    SUM(Sales[Number_of_Reviews]),
    Sales[Order_Date]
)

QTD Sales = 
TOTALQTD(
    SUM(Sales_Data[Price_Rupees]), 
    'Date Table'[Date])

Date Table = 
CALENDAR(
    MIN(Sales_Data[Order_Date]), 
    MAX(Sales_Data[Order_Date]))

Month Name = 
FORMAT(
    'Date Table'[Date], "MMM")

Month Number = 
MONTH(
    'Date Table'[Date])

Week = 
WEEKNUM(
    'Date Table'[Date])

Quarter Number = 
QUARTER(
    'Date Table'[Date])

Qtr = 
CONCATENATE(
    "Qtr",'Date Table'[Quarter Number])