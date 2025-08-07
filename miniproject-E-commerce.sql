CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(10, 2),
    payment_date DATE,
    method VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
INSERT INTO customers VALUES
(1, 'John Doe', 'john@example.com', 'New York'),
(2, 'Jane Smith', 'jane@example.com', 'Chicago'),
(3, 'Robert Brown', 'robert@example.com', 'Houston'),
(4, 'Emily Davis', 'emily@example.com', 'Seattle'),
(5, 'Michael Lee', 'michael@example.com', 'Boston'),
(6, 'Laura Wilson', 'laura@example.com', 'Austin'),
(7, 'David Clark', 'david@example.com', 'Denver'),
(8, 'Sarah Lewis', 'sarah@example.com', 'Miami'),
(9, 'Kevin Walker', 'kevin@example.com', 'Dallas'),
(10, 'Olivia Hall', 'olivia@example.com', 'San Diego'),
(11, 'Daniel Young', 'daniel@example.com', 'San Jose'),
(12, 'Sophia King', 'sophia@example.com', 'Orlando'),
(13, 'James Wright', 'james@example.com', 'Phoenix'),
(14, 'Chloe Scott', 'chloe@example.com', 'Atlanta'),
(15, 'Liam Adams', 'liam@example.com', 'Charlotte'),
(16, 'Isabella Baker', 'isabella@example.com', 'Las Vegas'),
(17, 'William Turner', 'william@example.com', 'Tampa'),
(18, 'Mia Carter', 'mia@example.com', 'Portland'),
(19, 'Ethan Collins', 'ethan@example.com', 'Detroit'),
(20, 'Ava Mitchell', 'ava@example.com', 'Baltimore');
INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 750.00),
(2, 'Smartphone', 'Electronics', 500.00),
(3, 'Headphones', 'Electronics', 80.00),
(4, 'Keyboard', 'Electronics', 40.00),
(5, 'Monitor', 'Electronics', 150.00),
(6, 'Desk Chair', 'Furniture', 120.00),
(7, 'Notebook', 'Stationery', 5.00),
(8, 'Pen Pack', 'Stationery', 2.50),
(9, 'Backpack', 'Accessories', 45.00),
(10, 'Water Bottle', 'Accessories', 15.00),
(11, 'Webcam', 'Electronics', 60.00),
(12, 'Mouse', 'Electronics', 25.00),
(13, 'Tablet', 'Electronics', 300.00),
(14, 'Printer', 'Electronics', 200.00),
(15, 'USB Drive', 'Electronics', 20.00),
(16, 'Office Lamp', 'Furniture', 35.00),
(17, 'Desk', 'Furniture', 180.00),
(18, 'Calculator', 'Electronics', 25.00),
(19, 'Drawing Pad', 'Stationery', 10.00),
(20, 'Cable Organizer', 'Accessories', 8.00);

INSERT INTO orders VALUES
(1, 1, '2025-08-01', 'Delivered'),
(2, 2, '2025-08-01', 'Pending'),
(3, 3, '2025-08-02', 'Cancelled'),
(4, 4, '2025-08-02', 'Delivered'),
(5, 5, '2025-08-03', 'Delivered'),
(6, 6, '2025-08-03', 'Shipped'),
(7, 7, '2025-08-04', 'Pending'),
(8, 8, '2025-08-04', 'Delivered'),
(9, 9, '2025-08-05', 'Pending'),
(10, 10, '2025-08-05', 'Delivered'),
(11, 11, '2025-08-06', 'Delivered'),
(12, 12, '2025-08-06', 'Shipped'),
(13, 13, '2025-08-06', 'Cancelled'),
(14, 14, '2025-08-06', 'Pending'),
(15, 15, '2025-08-06', 'Delivered'),
(16, 16, '2025-08-07', 'Delivered'),
(17, 17, '2025-08-07', 'Shipped'),
(18, 18, '2025-08-07', 'Delivered'),
(19, 19, '2025-08-07', 'Pending'),
(20, 20, '2025-08-07', 'Delivered');
INSERT INTO order_items VALUES
(1, 1, 1, 1),
(2, 2, 2, 1),
(3, 3, 3, 2),
(4, 4, 4, 1),
(5, 5, 5, 2),
(6, 6, 6, 1),
(7, 7, 7, 3),
(8, 8, 8, 4),
(9, 9, 9, 2),
(10, 10, 10, 1),
(11, 11, 11, 1),
(12, 12, 12, 1),
(13, 13, 13, 1),
(14, 14, 14, 1),
(15, 15, 15, 1),
(16, 16, 16, 1),
(17, 17, 17, 1),
(18, 18, 18, 2),
(19, 19, 19, 1),
(20, 20, 20, 3);
INSERT INTO payments VALUES
(1, 1, 750.00, '2025-08-01', 'Credit Card'),
(2, 2, 500.00, '2025-08-01', 'UPI'),
(3, 3, 160.00, '2025-08-02', 'Credit Card'),
(4, 4, 40.00, '2025-08-02', 'Cash'),
(5, 5, 300.00, '2025-08-03', 'Debit Card'),
(6, 6, 120.00, '2025-08-03', 'UPI'),
(7, 7, 15.00, '2025-08-04', 'Cash'),
(8, 8, 10.00, '2025-08-04', 'Wallet'),
(9, 9, 90.00, '2025-08-05', 'UPI'),
(10, 10, 15.00, '2025-08-05', 'Debit Card'),
(11, 11, 60.00, '2025-08-06', 'Credit Card'),
(12, 12, 25.00, '2025-08-06', 'Wallet'),
(13, 13, 300.00, '2025-08-06', 'Cash'),
(14, 14, 200.00, '2025-08-06', 'UPI'),
(15, 15, 20.00, '2025-08-06', 'Credit Card'),
(16, 16, 35.00, '2025-08-07', 'UPI'),
(17, 17, 180.00, '2025-08-07', 'Wallet'),
(18, 18, 50.00, '2025-08-07', 'Cash'),
(19, 19, 10.00, '2025-08-07', 'Credit Card'),
(20, 20, 24.00, '2025-08-07', 'Debit Card');
-- 1. Retrieve Customer Purchase History
SELECT c.name, o.order_id, o.order_date, o.total_amount, o.order_status
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;

-- 2. Identify Best-Selling Products
SELECT p.name, SUM(od.quantity) AS total_sold
FROM order_details od
JOIN products p ON od.product_id = p.product_id
GROUP BY p.name
ORDER BY total_sold DESC;


-- 4. Customers with Most Orders
SELECT c.name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_orders DESC;
-- Indexes
CREATE INDEX idx_customer_id ON orders(customer_id);
CREATE INDEX idx_product_id ON order_details(product_id);
CREATE INDEX idx_order_id ON order_details(order_id);

-- Security Best Practices (conceptual, not executable here)
-- ✔ Use prepared statements in application code (e.g., with PHP, Python, etc.)
-- ✔ Use parameterized queries
-- ✔ Grant least privilege access to database users
-- ✔ Avoid exposing sensitive columns to unauthorized users
