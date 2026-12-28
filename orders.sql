DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
  order_id     INT PRIMARY KEY,
  customer_id  INT,
  order_date   DATE,
  status       VARCHAR(20),
  total_amount DECIMAL(10,2),
  discount_pct DECIMAL(5,2)
);

INSERT INTO orders VALUES
(101, 1,  '2024-06-01', 'delivered',  120.50, 10.00),
(102, 2,  '2024-06-03', 'delivered',   45.00, NULL),
(103, 1,  '2024-06-10', 'cancelled',   89.99, NULL),
(104, 3,  '2024-06-12', 'delivered',  240.00, 15.00),
(105, 6,  '2024-06-15', 'shipped',     32.75, NULL),
(106, 4,  '2024-06-20', 'delivered',   18.50, 5.00),
(107, 8,  '2024-06-22', 'delivered',  310.00, 20.00),
(108, 2,  '2024-06-25', 'returned',    60.00, NULL),
(109, 6,  '2024-06-28', 'delivered',   75.25, NULL),
(110, 9,  '2024-07-02', 'shipped',    150.00, 10.00),
(111, 5,  '2024-07-05', 'delivered',   27.99, NULL),
(112, 1,  '2024-07-09', 'delivered',   99.00, 5.00);