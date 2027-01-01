-- select AVG(total_amount) as avg_delivered_order
-- from orders
-- where status = 'delivered';

-- select min(total_amount) as smallest_order, max(total_amount) as largest_order
-- from orders
-- WHERE status = 'delivered';

-- SELECT COUNT(discount_pct) AS orders_with_discount
-- FROM orders;

-- SELECT AVG(COALESCE(discount_pct, 0)) as avg_discount_all
-- from orders;

-- SELECT customer_id, COUNT(*) AS num_orders
-- FROM orders
-- GROUP BY customer_id
-- ORDER BY num_orders DESC ;


-- SELECT status, COUNT(*), SUM(total_amount) 
-- FROM orders GROUP BY status;

-- SELECT category, COUNT(*) FROM products GROUP BY category;

-- SELECT customer_id, COUNT(*) FROM orders 
-- GROUP BY customer_id HAVING COUNT(*) >= 2;

-- SELECT category, AVG(price) FROM products GROUP BY category;

-- SELECT status, SUM(total_amount), COUNT(*) FROM orders GROUP BY STATUS;

-- SELECT category, COUNT(*) AS num_products
-- FROM products
-- GROUP BY category;

-- SELECT category, ROUND(AVG(price),2) as avg_price
-- from products
-- GROUP BY category
-- order BY avg_price DESC;

-- SELECT category, AVG(price) as avg_price
-- from products
-- GROUP BY category
-- HAVING avg(price) > 35; 

-- SELECT customer_id, COUNT(*) as delivered_orders
-- FROM orders
-- where status = 'delivered'
-- group by customer_id
-- having count(*) >= 2;

-- SELECT product_id, SUM(quantity) AS units_sold
-- FROM order_items
-- GROUP BY product_id
-- ORDER BY units_sold DESC;

-- SELECT product_id, SUM(quantity) AS units_sold
-- FROM order_items
-- GROUP BY product_id
-- HAVING SUM(quantity) >= 5;

-- SELECT customer_id, sum(total_amount) as delivered_spend
-- from orders
-- WHERE status = 'delivered'
-- GROUP BY customer_id
-- HAVING sum(total_amount) > 100
-- ORDER BY delivered_spend DESC;

-- SELECT category, AVG(price) AS avg_price
-- FROM products
-- GROUP BY category
-- HAVING AVG(price) < 200
-- order by avg_price DESC;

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

SELECT p.product_name, sum(oi.quantity) as units_sold
-- FROM order_items as oi
-- INNER JOIN products as p
-- on oi.product_id = p.product_id
-- GROUP BY p.product_id, p.product_name
-- ORDER BY units_sold DESC;


