-- 1. Revenue by country, converted to USD. Cancelled orders are excluded.
SELECT c.country_name,
       ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100) * o.fx_to_usd), 2) AS revenue_usd,
       COUNT(DISTINCT o.order_id) AS orders
FROM retail.orders AS o
JOIN retail.stores AS s ON s.store_id = o.store_id
JOIN retail.countries AS c ON c.country_code = s.country_code
JOIN retail.order_items AS oi ON oi.order_id = o.order_id
WHERE o.order_status = 'completed'
GROUP BY c.country_name
ORDER BY revenue_usd DESC;

-- 2. Monthly revenue with month-over-month change using a CTE and LAG.
WITH monthly AS (
    SELECT DATE_TRUNC('month', o.ordered_at)::date AS month,
           SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100) * o.fx_to_usd) AS revenue_usd
    FROM retail.orders AS o
    JOIN retail.order_items AS oi ON oi.order_id = o.order_id
    WHERE o.order_status = 'completed'
    GROUP BY 1
)
SELECT month, ROUND(revenue_usd, 2) AS revenue_usd,
       ROUND(revenue_usd - LAG(revenue_usd) OVER (ORDER BY month), 2) AS change_vs_previous_month
FROM monthly
ORDER BY month;

-- 3. Rank products inside each category.
WITH product_sales AS (
    SELECT p.category, p.product_name,
           SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100) * o.fx_to_usd) AS revenue_usd
    FROM retail.products AS p
    JOIN retail.order_items AS oi ON oi.product_id = p.product_id
    JOIN retail.orders AS o ON o.order_id = oi.order_id
    WHERE o.order_status = 'completed'
    GROUP BY p.category, p.product_name
)
SELECT category, product_name, ROUND(revenue_usd, 2) AS revenue_usd,
       DENSE_RANK() OVER (PARTITION BY category ORDER BY revenue_usd DESC) AS category_rank
FROM product_sales
ORDER BY category, category_rank;

-- 4. Customer lifetime value and order count; correlated subquery adds a detail metric.
SELECT c.customer_name,
       COUNT(DISTINCT o.order_id) AS completed_orders,
       ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100) * o.fx_to_usd), 2) AS lifetime_value_usd,
       (SELECT MIN(o2.ordered_at) FROM retail.orders AS o2
        WHERE o2.customer_id = c.customer_id AND o2.order_status = 'completed') AS first_order_date
FROM retail.customers AS c
JOIN retail.orders AS o ON o.customer_id = c.customer_id AND o.order_status = 'completed'
JOIN retail.order_items AS oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY lifetime_value_usd DESC;

-- 5. Running monthly revenue total.
WITH monthly AS (
    SELECT DATE_TRUNC('month', o.ordered_at)::date AS month,
           SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100) * o.fx_to_usd) AS revenue_usd
    FROM retail.orders AS o JOIN retail.order_items AS oi ON oi.order_id = o.order_id
    WHERE o.order_status = 'completed'
    GROUP BY 1
)
SELECT month, ROUND(revenue_usd, 2) AS revenue_usd,
       ROUND(SUM(revenue_usd) OVER (ORDER BY month ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW), 2) AS running_revenue_usd
FROM monthly ORDER BY month;

-- 6. Highest-value customer in each region using ROW_NUMBER.
WITH customer_region_sales AS (
    SELECT r.region_name, c.customer_id, c.customer_name,
           SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100) * o.fx_to_usd) AS revenue_usd
    FROM retail.regions AS r
    JOIN retail.countries AS country ON country.region_id = r.region_id
    JOIN retail.customers AS c ON c.country_code = country.country_code
    JOIN retail.orders AS o ON o.customer_id = c.customer_id AND o.order_status = 'completed'
    JOIN retail.order_items AS oi ON oi.order_id = o.order_id
    GROUP BY r.region_name, c.customer_id, c.customer_name
), ranked AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY region_name ORDER BY revenue_usd DESC, customer_id) AS position
    FROM customer_region_sales
)
SELECT region_name, customer_name, ROUND(revenue_usd, 2) AS revenue_usd
FROM ranked WHERE position = 1 ORDER BY region_name;