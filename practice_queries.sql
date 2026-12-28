select AVG(total_amount) as avg_delivered_order
from orders
where status = 'delivered';