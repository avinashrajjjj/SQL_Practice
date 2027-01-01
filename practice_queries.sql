

SELECT o.customer_id, c.first_name
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id;