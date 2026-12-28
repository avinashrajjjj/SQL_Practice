DROP TABLE IF EXISTS products;

CREATE TABLE products (
  product_id   INT PRIMARY KEY,
  product_name VARCHAR(60),
  category     VARCHAR(30),
  price        DECIMAL(8,2),
  stock_qty    INT
);

INSERT INTO products VALUES
(1,  'Wireless Mouse',       'Electronics', 24.99, 120),
(2,  'Mechanical Keyboard',  'Electronics', 89.50,  45),
(3,  'USB-C Cable',          'Electronics',  9.99, 300),
(4,  'SQL for Beginners',    'Books',       29.00,  60),
(5,  'Data Storytelling',    'Books',       34.50,   0),
(6,  'Yoga Mat',             'Fitness',     22.00,  80),
(7,  'Pro Dumbbell Set',     'Fitness',    120.00,  15),
(8,  'Building Blocks Pro',  'Toys',        45.00,  NULL),
(9,  'Puzzle 1000pc',        'Toys',        18.75,  40),
(10, 'Desk Lamp',            'Home',        32.00,  25);