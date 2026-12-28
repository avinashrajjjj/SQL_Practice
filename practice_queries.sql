-- select AVG(total_amount) as avg_delivered_order
-- from orders
-- where status = 'delivered';

select min(total_amount) as smallest_order, max(total_amount) as largest_order
from orders
WHERE status = 'delivered';