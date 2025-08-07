CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    gender VARCHAR(10),
    email VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    category_id INT
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE dim_customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    gender VARCHAR(10)
);

CREATE TABLE dim_product (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE dim_category (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);

CREATE TABLE dim_time (
    time_id INT PRIMARY KEY,
    date DATE,
    month VARCHAR(10),
    year INT
);

CREATE TABLE fact_orders (
    order_item_id INT PRIMARY KEY,
    time_id INT,
    customer_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (time_id) REFERENCES dim_time(time_id),
    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);
-- Top 5 Selling Products
SELECT dp.name, SUM(quantity) AS total_sold
FROM fact_orders f
JOIN dim_product dp ON f.product_id = dp.product_id
GROUP BY dp.name
ORDER BY total_sold DESC
LIMIT 5;

-- Roll-up by category and month
SELECT dc.category_name, dt.month, SUM(quantity * price) AS revenue
FROM fact_orders f
JOIN dim_product dp ON f.product_id = dp.product_id
JOIN dim_category dc ON dp.category_id = dc.category_id
JOIN dim_time dt ON f.time_id = dt.time_id
GROUP BY dc.category_name, dt.month;
