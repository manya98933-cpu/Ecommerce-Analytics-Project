USE ecommerce_analytics;

-- =========================================
-- 4. BASIC ANALYSIS
-- =========================================

-- 1. Total Revenue of Business
 
 -- How much money did the company generate overall?
 
 SELECT SUM(total_amount) AS total_revenue
 FROM orders ;
  
 -- verfying using order_items 
  
 SELECT SUM(quantity * price ) AS total_revenue 
 from order_items;

SELECT 
    o.order_id,
    o.total_amount,
    SUM(oi.quantity * oi.price) AS calculated_total,
    (o.total_amount - SUM(oi.quantity * oi.price)) AS difference
FROM orders o
 JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.total_amount
 HAVING difference <> 0;

UPDATE orders
SET total_amount = 26600
WHERE order_id = 1001;

-- 2. Revenue Per Month
SELECT 
DATE_FORMAT(order_date, '%Y-%m') AS month,
SUM(total_amount) AS monthly_revenue
FROM orders
GROUP BY month
ORDER BY month;

-- top 5 customer by revenue

SELECT c.customer_id, c.name , SUM(o.total_amount) AS total_spent
FROM customers c 
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id , c.name
ORDER BY total_spent DESC 
LIMIT 5 ;

-- 4.Most Profitable Category
SELECT p.category , SUM((p.selling_price - p.cost_price) * oi.quantity) AS total_profit 
FROM products p
JOIN order_items oi ON P.product_id = oi.product_id
GROUP BY p.category 
ORDER BY total_profit DESC ;

-- Repeat customers

SELECT customer_id, COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 1;