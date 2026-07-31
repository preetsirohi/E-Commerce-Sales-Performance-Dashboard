-- View complete sales data
SELECT *
FROM ecommerce_sales;

-- Total sales
SELECT SUM(price_rupees) AS total_sales
FROM ecommerce_sales;

-- Sales by product category
SELECT
    product_category,
    SUM(price_rupees) AS total_sales
FROM ecommerce_sales
GROUP BY product_category
ORDER BY total_sales DESC;

-- Sales by product description
SELECT
    product_description,
    SUM(price_rupees) AS total_sales
FROM ecommerce_sales
GROUP BY product_description
ORDER BY total_sales DESC;

-- Monthly sales analysis
SELECT
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    SUM(price_rupees) AS monthly_sales
FROM ecommerce_sales
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY month_number;

-- Quarterly sales analysis
SELECT
    QUARTER(order_date) AS quarter_number,
    SUM(price_rupees) AS quarterly_sales
FROM ecommerce_sales
GROUP BY QUARTER(order_date)
ORDER BY quarter_number;

-- Total products shipped
SELECT SUM(shipped) AS total_products_shipped
FROM ecommerce_sales;

-- Total reviews by category
SELECT
    product_category,
    SUM(number_of_reviews) AS total_reviews
FROM ecommerce_sales
GROUP BY product_category
ORDER BY total_reviews DESC;

-- Top 5 products by sales
SELECT
    product_description,
    SUM(price_rupees) AS total_sales
FROM ecommerce_sales
GROUP BY product_description
ORDER BY total_sales DESC
LIMIT 5;