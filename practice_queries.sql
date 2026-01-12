
-- Q1: Revenue per category
SELECT p.category, SUM(o.amount) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Q2: Top 5 users by lifetime spend
SELECT u.user_id, SUM(o.amount) AS total_spend
FROM users u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id
ORDER BY total_spend DESC
LIMIT 5;

-- Q3: Users with no orders in the last 30 days
SELECT DISTINCT o.user_id
FROM orders o
LEFT ANTI JOIN (
    SELECT user_id
    FROM orders
    WHERE order_date >= CURRENT_DATE() - INTERVAL 30 DAY
) recent
ON o.user_id = recent.user_id;
