
-- Initial data exploration
-- Only the train split has delivery dates, so delivery analyses filter on source_split.
-- days_vs_estimate: negative = early, 0 = on the estimated day, positive = late.

CREATE OR REPLACE VIEW delivered_orders AS
SELECT *,
       DATE_DIFF('day', order_estimated_delivery_date,
                 CAST(order_delivered_timestamp AS DATE)) AS days_vs_estimate
FROM orders
WHERE source_split = 'train'
  AND order_delivered_timestamp IS NOT NULL;

-- 1.How many orders are there per order_status?
SELECT order_status, COUNT(*) AS orders_count
FROM orders
WHERE source_split = 'train'
GROUP BY order_status
ORDER BY orders_count DESC;

-- 2.What is the date range of the orders?
SELECT MIN(order_purchase_timestamp) AS first_order,
       MAX(order_purchase_timestamp) AS last_order
FROM orders;

-- 3.Top 5 states by number of customers
-- Note: customer_id is unique per order, so this counts customer records, not people.
SELECT customer_state, COUNT(*) AS customer_count
FROM customers
GROUP BY customer_state
ORDER BY customer_count DESC
LIMIT 5;

-- 4.Average price and average shipping cost
SELECT ROUND(AVG(price), 2) AS avg_price,
       ROUND(AVG(shipping_charges), 2) AS avg_shipping
FROM orderitems;

-- 5.Shipping cost as a percentage of price, on average
SELECT ROUND(100 * AVG(shipping_charges / price), 2) AS avg_shipping_pct_of_price
FROM orderitems
WHERE price > 0;
-- NOTE:the per-item average is inflated by a long right tail: some items have
-- shipping costs many times their price (up to ~205x), so mean (83%) >> median (22%).

--5.1. Shipping as a share of total revenue
SELECT ROUND(100 * SUM(shipping_charges) / SUM(price), 2) AS shipping_pct_of_price
FROM orderitems;
--NOTE: SUM(shipping)/SUM(price) = share of total revenue that goes to shipping (~13%)

-- 6.How many delivered orders arrived late, and what percentage is that?
SELECT COUNT(*) AS delivered,
       SUM(CASE WHEN days_vs_estimate > 0 THEN 1 ELSE 0 END) AS late,
       ROUND(100.0 * SUM(CASE WHEN days_vs_estimate > 0 THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_late
FROM delivered_orders;

-- 7.Average days between purchase and actual delivery
SELECT ROUND(AVG(DATE_DIFF('day', order_purchase_timestamp, order_delivered_timestamp)), 1) AS avg_days
FROM delivered_orders;

-- 8.Which 5 customer states have the highest percentage of late orders?
SELECT c.customer_state,
       COUNT(*) AS delivered,
       SUM(CASE WHEN d.days_vs_estimate > 0 THEN 1 ELSE 0 END) AS late,
       ROUND(100.0 * SUM(CASE WHEN d.days_vs_estimate > 0 THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_late
FROM delivered_orders d
JOIN customers c ON d.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY pct_late DESC
LIMIT 5;

-- 9.Orders without a delivery date, by split and status
SELECT source_split, order_status, COUNT(*) AS orders_count
FROM orders
WHERE order_delivered_timestamp IS NULL
GROUP BY source_split, order_status
ORDER BY orders_count DESC;

-- 10.Products: total rows, distinct products and rows without a category
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT product_id) AS distinct_products,
       SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS missing_category
FROM products;
