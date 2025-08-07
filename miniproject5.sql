CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    name VARCHAR(100),
    cuisine VARCHAR(50)
);

CREATE TABLE drivers (
    driver_id INT PRIMARY KEY,
    name VARCHAR(100),
    region VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    driver_id INT,
    order_time DATETIME,
    delivery_time DATETIME,
    cost DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id),
    FOREIGN KEY (driver_id) REFERENCES drivers(driver_id)
);
CREATE TABLE dim_customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE dim_restaurant (
    restaurant_id INT PRIMARY KEY,
    name VARCHAR(100),
    cuisine VARCHAR(50)
);

CREATE TABLE dim_driver (
    driver_id INT PRIMARY KEY,
    name VARCHAR(100),
    region VARCHAR(50)
);

CREATE TABLE dim_time (
    time_id INT PRIMARY KEY,
    order_date DATE,
    month VARCHAR(10),
    year INT
);

CREATE TABLE fact_delivery (
    order_id INT PRIMARY KEY,
    time_id INT,
    customer_id INT,
    restaurant_id INT,
    driver_id INT,
    delivery_duration INT,
    cost DECIMAL(10,2),
    FOREIGN KEY (time_id) REFERENCES dim_time(time_id),
    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES dim_restaurant(restaurant_id),
    FOREIGN KEY (driver_id) REFERENCES dim_driver(driver_id)
);
-- Average Delivery Time by Region
SELECT dd.region, AVG(delivery_duration) AS avg_delivery_time
FROM fact_delivery fd
JOIN dim_driver dd ON fd.driver_id = dd.driver_id
GROUP BY dd.region;

-- Food Trends by Cuisine
SELECT dr.cuisine, COUNT(*) AS total_orders
FROM fact_delivery fd
JOIN dim_restaurant dr ON fd.restaurant_id = dr.restaurant_id
GROUP BY dr.cuisine;

