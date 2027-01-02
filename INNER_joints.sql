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
-- SELECT o.order_id, c.first_name, c.city, o.total_amount
-- FROM orders AS o
-- INNER JOIN customers AS c ON o.customer_id = c.customer_id;

-- Delivered orders from London customers
-- SELECT o.order_id, c.first_name, o.total_amount
-- FROM orders AS o
-- INNER JOIN customers AS c ON o.customer_id = c.customer_id
-- WHERE c.city = 'London' AND o.status = 'delivered';

-- Each order line with the product name
-- SELECT oi.order_id, p.product_name, oi.quantity
-- FROM order_items as oi
-- INNER JOIN products as p on p.product_id = oi.product_id;

-- Delivered revenue per city
-- SELECT c.city, sum(o.total_amount) as revenue
-- FROM customers as C
-- INNER JOIN orders as o ON c.customer_id = o.customer_id
-- WHERE o.status = 'delivered'
-- GROUP BY c.city
-- ORDER BY revenue DESC;

-- Premium vs non-premium delivered revenue
-- SELECT c.is_premium, sum(o.total_amount) as delivered_revenue
-- from customers as C
-- INNER JOIN orders as o on o.customer_id = c.customer_id
-- WHERE o.status = 'DELIVERED'
-- GROUP BY c.is_premium
-- ORDER BY delivered_revenue DESC;

-- Customers with 2 or more orders, by name
-- SELECT C.first_name, COUNT(*) AS num_orders
-- FROM customers AS c
-- INNER JOIN Orders AS o ON c.customer_id = o.customer_id
-- GROUP BY c.customer_id, c.first_name
-- HAVING COUNT(*) >= 2
-- ORDER BY num_orders DESC;

-- Revenue per product category (quantity × unit price)
-- SELECT P.category, sum(oi.quantity * oi.unit_price) as line_revenue
-- FROM order_items as oi
-- INNER JOIN products as p on p.product_id = oi.product_id
-- GROUP BY p.category
-- ORDER BY line_revenue DESC;

-- Which customers bought Electronics?
-- SELECT DISTINCT c.first_name
-- FROM customers AS c
-- JOIN orders      AS o  ON c.customer_id = o.customer_id
-- JOIN order_items AS oi ON o.order_id    = oi.order_id
-- JOIN products    AS p  ON oi.product_id = p.product_id
-- WHERE p.category = 'Electronics';

-- Everything Aarav bought
-- SELECT o.order_id, p.product_name, oi.quantity
-- FROM Customers as C
-- JOIN Orders as o on c.customer_id = o.customer_id
-- JOIN order_items as oi on oi.order_id = o.order_id
-- JOIN products as p on p.product_id = oi.product_id
-- WHERE c.first_name = 'aarav'
-- ORDER BY o.order_id;

-- Orders that included low-stock products
-- SELECT oi.order_id, p.product_name, p.stock_qty
-- FROM order_items as oi
-- INNER JOIN products as p on p.product_id = oi.product_id
-- WHERE p.stock_qty < 30
-- ORDER BY oi.order_id; 