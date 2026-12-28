DROP TABLE IF EXISTS order_items;

CREATE TABLE order_items (
  item_id    INT PRIMARY KEY,
  order_id   INT,
  product_id INT,
  quantity   INT,
  unit_price DECIMAL(8,2)
);

INSERT INTO order_items VALUES
(1,  101, 2,  1, 89.50),
(2,  101, 3,  3,  9.99),
(3,  102, 4,  1, 29.00),
(4,  102, 3,  1,  9.99),
(5,  103, 7,  1, 120.00),
(6,  104, 7,  2, 120.00),
(7,  105, 6,  1, 22.00),
(8,  106, 9,  1, 18.75),
(9,  107, 2,  2, 89.50),
(10, 107, 1,  5, 24.99),
(11, 108, 10, 1, 32.00),
(12, 109, 1,  3, 24.99),
(13, 110, 8,  2, 45.00),
(14, 111, 4,  1, 29.00),
(15, 112, 6,  2, 22.00);

