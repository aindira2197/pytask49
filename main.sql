CREATE TABLE customers (
  id INT PRIMARY KEY,
  name VARCHAR(255),
  email VARCHAR(255)
);

CREATE TABLE orders (
  id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  total DECIMAL(10, 2),
  FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE products (
  id INT PRIMARY KEY,
  name VARCHAR(255),
  price DECIMAL(10, 2)
);

CREATE TABLE order_items (
  id INT PRIMARY KEY,
  order_id INT,
  product_id INT,
  quantity INT,
  FOREIGN KEY (order_id) REFERENCES orders(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (id, name, email) VALUES
  (1, 'John Doe', 'john.doe@example.com'),
  (2, 'Jane Doe', 'jane.doe@example.com'),
  (3, 'Bob Smith', 'bob.smith@example.com');

INSERT INTO orders (id, customer_id, order_date, total) VALUES
  (1, 1, '2022-01-01', 100.00),
  (2, 1, '2022-01-15', 200.00),
  (3, 2, '2022-02-01', 50.00),
  (4, 3, '2022-03-01', 150.00);

INSERT INTO products (id, name, price) VALUES
  (1, 'Product A', 20.00),
  (2, 'Product B', 30.00),
  (3, 'Product C', 40.00),
  (4, 'Product D', 50.00);

INSERT INTO order_items (id, order_id, product_id, quantity) VALUES
  (1, 1, 1, 2),
  (2, 1, 2, 1),
  (3, 2, 3, 3),
  (4, 3, 1, 1),
  (5, 4, 2, 2),
  (6, 4, 4, 1);

CREATE VIEW customer_orders AS
  SELECT c.id, c.name, o.id AS order_id, o.order_date, o.total
  FROM customers c
  JOIN orders o ON c.id = o.customer_id;

CREATE VIEW order_details AS
  SELECT o.id, p.id AS product_id, p.name AS product_name, oi.quantity
  FROM orders o
  JOIN order_items oi ON o.id = oi.order_id
  JOIN products p ON oi.product_id = p.id;

CREATE PROCEDURE get_customer_orders(@customer_id INT)
AS
BEGIN
  SELECT * FROM customer_orders
  WHERE id = @customer_id;
END;

CREATE PROCEDURE get_order_details(@order_id INT)
AS
BEGIN
  SELECT * FROM order_details
  WHERE id = @order_id;
END;

EXEC get_customer_orders 1;
EXEC get_order_details 1;