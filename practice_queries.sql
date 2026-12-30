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

