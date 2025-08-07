-- Time Dimension
CREATE TABLE dim_time (
    time_id INT PRIMARY KEY AUTO_INCREMENT,
    date DATE,
    day INT,
    month INT,
    quarter INT,
    year INT
);

-- Store Dimension
CREATE TABLE dim_store (
    store_id INT PRIMARY KEY AUTO_INCREMENT,
    store_name VARCHAR(100),
    location VARCHAR(100)
);

-- Product Dimension
CREATE TABLE dim_product (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Customer Dimension
CREATE TABLE dim_customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    gender VARCHAR(10),
    city VARCHAR(100)
);
-- Fact Sales Table
CREATE TABLE fact_sales (
    sales_id INT PRIMARY KEY AUTO_INCREMENT,
    time_id INT,
    store_id INT,
    product_id INT,
    customer_id INT,
    quantity INT,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (time_id) REFERENCES dim_time(time_id),
    FOREIGN KEY (store_id) REFERENCES dim_store(store_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id),
    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id)
);
-- Sample Insert (OLTP-like real-time entry)
INSERT INTO dim_time (date, day, month, quarter, year)
VALUES ('2025-08-07', 7, 8, 3, 2025);

INSERT INTO dim_store (store_name, location)
VALUES ('Central Supermarket', 'Chennai');

INSERT INTO dim_product (product_name, category, price)
VALUES ('Shampoo', 'Personal Care', 120.00);

INSERT INTO dim_customer (customer_name, gender, city)
VALUES ('Anjali Kumar', 'Female', 'Chennai');

-- Assume IDs = 1 for all above
INSERT INTO fact_sales (time_id, store_id, product_id, customer_id, quantity, total_amount)
VALUES (1, 1, 1, 1, 2, 240.00);
-- Simulate ETL process by selecting from OLTP staging table (not shown) into warehouse
-- INSERT INTO fact_sales (...)
-- SELECT ... FROM staging_sales;
SELECT dt.date, SUM(fs.total_amount) AS daily_sales
FROM fact_sales fs
JOIN dim_time dt ON fs.time_id = dt.time_id
GROUP BY dt.date
ORDER BY dt.date;
SELECT dt.year, dt.month, SUM(fs.total_amount) AS monthly_sales
FROM fact_sales fs
JOIN dim_time dt ON fs.time_id = dt.time_id
GROUP BY dt.year, dt.month
ORDER BY dt.year, dt.month;
SELECT dt.year, dt.quarter, SUM(fs.total_amount) AS quarterly_sales
FROM fact_sales fs
JOIN dim_time dt ON fs.time_id = dt.time_id
GROUP BY dt.year, dt.quarter
ORDER BY dt.year, dt.quarter;

