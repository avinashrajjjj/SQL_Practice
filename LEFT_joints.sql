-- SELECT c.first_name, o.order_id
-- FROM customers AS c
-- LEFT JOIN orders AS o
--        ON c.customer_id = o.customer_id;

-- Find customers with no orders
-- SELECT c.first_name
-- FROM customers AS c
-- LEFT JOIN orders AS o ON c.customer_id = o.customer_id
-- WHERE o.order_id IS NULL;

-- Products nobody bought
-- SELECT p.product_name
-- FROM products as p
-- LEFT JOIN order_items as oi ON oi.product_id = p.product_id
-- WHERE oi.item_id IS NULL;

