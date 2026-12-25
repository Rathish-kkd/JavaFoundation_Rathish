
-- Day 8 - Set 3: Retail Inventory Reservation
-- File: rank_report.sql

USE RetailInventoryReservation;

-- TASK 2: Products whose stock is below
-- the average stock of their category.
-- This uses a correlated subquery.

SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.stock_quantity
FROM products p
JOIN categories c
    ON p.category_id = c.category_id
WHERE p.stock_quantity < (
    SELECT AVG(p2.stock_quantity)
    FROM products p2
    WHERE p2.category_id = p.category_id
)
ORDER BY c.category_name, p.stock_quantity;


-- TASK 3: Rank products by sales within each category.
-- ROW_NUMBER assigns a separate rank to each product.
-- PARTITION BY restarts ranking for every category.

WITH ProductSales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category_id,
        c.category_name,
        SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM products p
    JOIN categories c
        ON p.category_id = c.category_id
    JOIN order_items oi
        ON p.product_id = oi.product_id
    JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'CONFIRMED'
    GROUP BY
        p.product_id,
        p.product_name,
        p.category_id,
        c.category_name
),
RankedProducts AS (
    SELECT
        product_id,
        product_name,
        category_id,
        category_name,
        total_sales,
        ROW_NUMBER() OVER (
            PARTITION BY category_id
            ORDER BY total_sales DESC, product_id
        ) AS product_rank
    FROM ProductSales
)
SELECT
    category_name,
    product_name,
    total_sales,
    product_rank
FROM RankedProducts
WHERE product_rank <= 3
ORDER BY category_name, product_rank;


-- TASK 4: Month-on-month sales using LAG and LEAD.
-- LAG gets the previous month's sales.
-- LEAD gets the next month's sales.

WITH MonthlySales AS (
    SELECT
        oi.product_id,
        p.product_name,
        DATE_FORMAT(o.order_date, '%Y-%m-01') AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS monthly_sales
    FROM order_items oi
    JOIN orders o
        ON oi.order_id = o.order_id
    JOIN products p
        ON oi.product_id = p.product_id
    WHERE o.order_status = 'CONFIRMED'
    GROUP BY
        oi.product_id,
        p.product_name,
        DATE_FORMAT(o.order_date, '%Y-%m-01')
),
SalesComparison AS (
    SELECT
        product_id,
        product_name,
        sales_month,
        monthly_sales,

        LAG(monthly_sales) OVER (
            PARTITION BY product_id
            ORDER BY sales_month
        ) AS previous_month_sales,

        LEAD(monthly_sales) OVER (
            PARTITION BY product_id
            ORDER BY sales_month
        ) AS next_month_sales

    FROM MonthlySales
)
SELECT
    product_name,
    sales_month,
    monthly_sales,
    previous_month_sales,

    monthly_sales - previous_month_sales
        AS change_from_previous_month,

    next_month_sales,

    next_month_sales - monthly_sales
        AS change_to_next_month

FROM SalesComparison
ORDER BY product_id, sales_month;


-- Additional verification: Total sales by category

SELECT
    c.category_name,
    SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM categories c
JOIN products p
    ON c.category_id = p.category_id
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'CONFIRMED'
GROUP BY c.category_id, c.category_name
ORDER BY category_revenue DESC;
