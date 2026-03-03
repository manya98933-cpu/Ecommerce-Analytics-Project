USE ecommerce_analytics;

-- =========================================
-- 5. ADVANCED ANALYTICS
-- =========================================


-- 1️ Customer Lifetime Value (CLV)
SELECT c.customer_id, c.name,
COUNT(o.order_id) AS total_orders,
SUM(o.total_amount) AS lifetime_value,
AVG(total_amount) AS avg_order_value
FROM customers c 
JOIN orders o ON c.customer_id = o.customer_id 
GROUP BY c.customer_id, c.name
ORDER BY lifetime_value DESC ;


-- Revenue Contribution %
WITH customer_revenue AS (
SELECT c.customer_id ,c.name,
SUM(o.total_amount) AS total_spent 
FROM customers c 
JOIN orders o ON c.customer_id = o.customer_id 
GROUP BY c.customer_id, c.name 
)
SELECT *,
ROUND((total_spent / SUM(total_spent) over())* 100,2) AS revenue_percentage 
FROM customer_revenue 
ORDER BY total_spent DESC ;

-- RFM Segmentation
-- RFM = Recency, Frequency, Monetary

SELECT c.customer_id, c.name,
DATEDIFF('2024-05-31',MAX(o.order_date)) AS recency_days,
COUNT(o.order_id) AS frequency,
SUM(o.total_amount) AS monetary_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY monetary_value DESC;

-- 5. Cohort Retention Analysis (Basic Version)

WITH first_order AS (
SELECT customer_id ,
MIN(date_format(order_date, '%Y-%m')) AS cohort_month
FROM orders 
GROUP BY customer_id
)
SELECT f.cohort_month,
DATE_FORMAT(o.order_date,'%y,%m') AS order_month,
COUNT(DISTINCT o.customer_id) AS active_customers
FROM first_order f
JOIN orders o ON f.customer_id = o.customer_id
GROUP BY f.cohort_month, order_month
ORDER BY f.cohort_month, order_month;

