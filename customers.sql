DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  first_name  VARCHAR(50),
  last_name   VARCHAR(50),
  email       VARCHAR(80),
  city        VARCHAR(50),
  signup_date DATE,
  is_premium  BOOLEAN
);

INSERT INTO customers VALUES
(1, 'Aarav', 'Sharma', 'aarav.sharma@gmail.com',  'Mumbai',    '2024-01-15', TRUE),
(2, 'Maya',  'Patel',  'maya.patel@yahoo.com',    'Delhi',     '2024-02-03', FALSE),
(3, 'Liam',  'Chen',   'liam.chen@company.com',   'Singapore', '2024-02-20', TRUE),
(4, 'Sofia', 'Garcia', 'sofia.garcia@gmail.com',  'Madrid',    '2024-03-11', FALSE),
(5, 'Noah',  'Smith',  'noah.smith@outlook.com',  'London',    '2024-03-25', FALSE),
(6, 'Priya', 'Nair',   'priya.nair@gmail.com',    'Mumbai',    '2024-04-02', TRUE),
(7, 'Omar',  'Hassan', 'omar.hassan@company.com', 'Dubai',     '2024-04-18', FALSE),
(8, 'Emma',  'Wilson', 'emma.wilson@yahoo.com',   'London',    '2024-05-07', TRUE),
(9, 'Kenji', 'Tanaka', 'kenji.tanaka@gmail.com',  'Tokyo',     '2024-05-21', FALSE),
(10,'Zara',  'Khan',   'zara.khan@outlook.com',   'Delhi',     '2024-06-09', FALSE);