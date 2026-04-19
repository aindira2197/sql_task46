CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    order_date DATE,
    total DECIMAL(10, 2)
) PARTITION BY RANGE (YEAR(order_date));

CREATE TABLE orders_2020 PARTITION OF orders FOR VALUES FROM ('2020-01-01') TO ('2021-01-01');
CREATE TABLE orders_2021 PARTITION OF orders FOR VALUES FROM ('2021-01-01') TO ('2022-01-01');
CREATE TABLE orders_2022 PARTITION OF orders FOR VALUES FROM ('2022-01-01') TO ('2023-01-01');

INSERT INTO orders (order_id, customer_id, order_date, total) 
VALUES (1, 1, '2020-01-01', 100.00);

INSERT INTO orders (order_id, customer_id, order_date, total) 
VALUES (2, 2, '2021-01-01', 200.00);

INSERT INTO orders (order_id, customer_id, order_date, total) 
VALUES (3, 3, '2022-01-01', 300.00);

SELECT * FROM orders_2020;
SELECT * FROM orders_2021;
SELECT * FROM orders_2022;

CREATE INDEX idx_orders_order_date ON orders (order_date);

CREATE VIEW orders_view AS 
SELECT order_id, customer_id, order_date, total 
FROM orders 
WHERE order_date >= '2020-01-01' AND order_date < '2023-01-01';

SELECT * FROM orders_view;

CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(255)
);

INSERT INTO customers (customer_id, customer_name) 
VALUES (1, 'John'),
       (2, 'Jane'),
       (3, 'Bob');

CREATE VIEW orders_with_customers AS 
SELECT o.order_id, o.customer_id, o.order_date, o.total, c.customer_name 
FROM orders o 
JOIN customers c ON o.customer_id = c.customer_id;

SELECT * FROM orders_with_customers;

CREATE TABLE order_items (
    order_item_id INT,
    order_id INT,
    product_id INT,
    quantity INT
);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity) 
VALUES (1, 1, 1, 2),
       (2, 1, 2, 1),
       (3, 2, 1, 1),
       (4, 2, 3, 2),
       (5, 3, 2, 3);

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(255)
);

INSERT INTO products (product_id, product_name) 
VALUES (1, 'Product A'),
       (2, 'Product B'),
       (3, 'Product C');

CREATE VIEW order_items_with_products AS 
SELECT oi.order_item_id, oi.order_id, oi.product_id, oi.quantity, p.product_name 
FROM order_items oi 
JOIN products p ON oi.product_id = p.product_id;

SELECT * FROM order_items_with_products;

CREATE TABLE invoices (
    invoice_id INT,
    order_id INT,
    invoice_date DATE,
    total DECIMAL(10, 2)
);

INSERT INTO invoices (invoice_id, order_id, invoice_date, total) 
VALUES (1, 1, '2020-01-15', 100.00),
       (2, 2, '2021-01-15', 200.00),
       (3, 3, '2022-01-15', 300.00);

CREATE VIEW invoices_with_orders AS 
SELECT i.invoice_id, i.order_id, i.invoice_date, i.total, o.order_date 
FROM invoices i 
JOIN orders o ON i.order_id = o.order_id;

SELECT * FROM invoices_with_orders;