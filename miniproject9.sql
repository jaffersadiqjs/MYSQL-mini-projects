CREATE TABLE drivers (
    driver_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE vehicles (
    vehicle_id INT PRIMARY KEY,
    model VARCHAR(100)
);

CREATE TABLE deliveries (
    delivery_id INT PRIMARY KEY,
    vehicle_id INT,
    driver_id INT,
    route VARCHAR(100),
    fuel_used DECIMAL(5,2),
    delivery_date DATE
);
CREATE TABLE dim_driver (
    driver_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE dim_vehicle (
    vehicle_id INT PRIMARY KEY,
    model VARCHAR(100)
);

CREATE TABLE dim_route (
    route_id INT PRIMARY KEY,
    route_name VARCHAR(100)
);

CREATE TABLE fact_delivery (
    delivery_id INT PRIMARY KEY,
    vehicle_id INT,
    driver_id INT,
    route_id INT,
    fuel_used DECIMAL(5,2),
    delivery_date DATE
);
-- Clean GPS/timestamps before insert
-- Fuel usage per trip
SELECT vehicle_id, AVG(fuel_used) AS avg_fuel
FROM fact_delivery
GROUP BY vehicle_id;

-- Driver performance
SELECT driver_id, COUNT(*) AS total_deliveries
FROM fact_delivery
GROUP BY driver_id;

