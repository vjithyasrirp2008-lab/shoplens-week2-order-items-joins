-- 1. Revenue, order count, units sold, and average line-item value by category (INNER JOIN + GROUP BY + HAVING)
SELECT
    c.category_name,
    COUNT(DISTINCT oi.order_id) AS orders_count,
    SUM(oi.quantity) AS total_units,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue,
    ROUND(AVG(oi.quantity * oi.unit_price), 2) AS avg_line_revenue
FROM order_items oi
INNER JOIN orders o
    ON oi.order_id = o.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
INNER JOIN categories c
    ON p.category_id = c.category_id
GROUP BY
    c.category_name
HAVING
    SUM(oi.quantity * oi.unit_price) >= 1000
ORDER BY
    total_revenue DESC;

-- 2. Monthly revenue by category (3-table JOIN + strftime + GROUP BY)
SELECT
    strftime('%Y-%m', o.order_date) AS order_month,
    c.category_name,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
INNER JOIN categories c
    ON p.category_id = c.category_id
GROUP BY
    strftime('%Y-%m', o.order_date),
    c.category_name
ORDER BY
    order_month,
    revenue DESC;

-- 3. LEFT JOIN across orders, order_items, and products (includes orders/items cleanly)
SELECT
    o.order_id,
    o.order_date,
    COUNT(oi.order_item_id) AS item_lines,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS order_total
FROM orders o
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
LEFT JOIN products p
    ON oi.product_id = p.product_id
GROUP BY
    o.order_id,
    o.order_date
ORDER BY
    o.order_id;