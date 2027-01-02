-- SELECT o.order_id, c.first_name, o.total_amount
-- FROM orders AS o
-- INNER JOIN customers AS c
--         ON o.customer_id = c.customer_id;

-- SELECT oi.order_id, oi.product_id, oi.quantity
-- FROM order_items AS oi
-- INNER JOIN orders AS o ON oi.order_id = o.order_id;

-- SELECT o.customer_id, c.first_name
-- FROM orders AS o
-- INNER JOIN customers AS c ON o.customer_id = c.customer_id;

-- SELECT o.order_id, c.first_name, o.total_amount
-- FROM orders as o
-- INNER JOIN customers as C
-- ON o.customer_id = c.customer_id;

-- SELECT
--     CONCAT(c.first_name, ' ', c.last_name) AS full_name,
--     o.order_id,
--     o.status
-- FROM orders AS o
-- INNER JOIN customers AS c
--     ON o.customer_id = c.customer_id
-- WHERE o.status IN ('cancelled', 'returned');

-- SELECT c.first_name, COunt(*) as num_orders
-- FROM customers as C
-- INNER JOIN orders as o
-- ON c.customer_id = o.customer_id
-- GROUP BY c.customer_id, c.first_name
-- ORDER BY num_orders DESC;

-- How many units have we sold in each product category, 
-- with the best category first?
-- SELECT p.product_name, sum(oi.quantity) as units_sold
-- FROM order_items as oi
-- INNER JOIN products as p
-- on oi.product_id = p.product_id
-- GROUP BY p.product_id, p.product_name
-- ORDER BY units_sold DESC;

-- Orders with the customer's name and city
SELECT o.order_id, c.first_name, c.city, o.total_amount
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id;

-- Delivered orders from London customers
SELECT o.order_id, c.first_name, o.total_amount
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
WHERE c.city = 'London' AND o.status = 'delivered';