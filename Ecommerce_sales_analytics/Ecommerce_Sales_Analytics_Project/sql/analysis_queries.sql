-- 1. KPI overview
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(100 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct
FROM orders;

-- 2. Monthly sales and profit trend
SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month,
       ROUND(SUM(sales), 2) AS sales,
       ROUND(SUM(profit), 2) AS profit,
       COUNT(DISTINCT order_id) AS orders
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY order_month;

-- 3. Sales and profit by region
SELECT region, ROUND(SUM(sales), 2) AS sales, ROUND(SUM(profit), 2) AS profit
FROM orders
GROUP BY region
ORDER BY sales DESC;

-- 4. Category and sub-category performance
SELECT product_category, product_sub_category,
       ROUND(SUM(sales), 2) AS sales,
       ROUND(SUM(profit), 2) AS profit,
       SUM(quantity_ordered_new) AS units_sold
FROM orders
GROUP BY product_category, product_sub_category
ORDER BY profit DESC;

-- 5. Top 10 customers by sales
SELECT customer_id, customer_name, ROUND(SUM(sales), 2) AS sales
FROM orders
GROUP BY customer_id, customer_name
ORDER BY sales DESC
LIMIT 10;

-- 6. Top 10 products by sales
SELECT product_name, ROUND(SUM(sales), 2) AS sales, ROUND(SUM(profit), 2) AS profit
FROM orders
GROUP BY product_name
ORDER BY sales DESC
LIMIT 10;

-- 7. Orders with negative profit
SELECT order_id, order_date, customer_name, product_name, sales, profit, discount, region
FROM orders
WHERE profit < 0
ORDER BY profit ASC
LIMIT 100;

-- 8. Shipping mode performance
SELECT ship_mode, COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(sales), 2) AS sales, ROUND(SUM(profit), 2) AS profit,
       ROUND(AVG(shipping_cost), 2) AS avg_shipping_cost
FROM orders
GROUP BY ship_mode
ORDER BY orders DESC;

-- 9. Return status summary (match returned order IDs to order rows)
SELECT r.status, COUNT(DISTINCT r.order_id) AS returned_order_ids,
       ROUND(SUM(o.sales), 2) AS matched_order_line_sales
FROM returns r
LEFT JOIN orders o ON r.order_id = o.order_id
GROUP BY r.status;

-- 10. Regional manager lookup
SELECT o.region, u.manager, ROUND(SUM(o.sales), 2) AS sales, ROUND(SUM(o.profit), 2) AS profit
FROM orders o
LEFT JOIN regional_managers u ON o.region = u.region
GROUP BY o.region, u.manager
ORDER BY sales DESC;

-- 11. Average discount and profit impact by category
SELECT product_category,
       ROUND(AVG(discount) * 100, 2) AS avg_discount_pct_if_discount_is_rate,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY product_category
ORDER BY total_sales DESC;

-- 12. Repeat customers (more than one distinct order)
SELECT customer_id, customer_name, COUNT(DISTINCT order_id) AS order_count,
       ROUND(SUM(sales), 2) AS lifetime_sales
FROM orders
GROUP BY customer_id, customer_name
HAVING COUNT(DISTINCT order_id) > 1
ORDER BY lifetime_sales DESC;
