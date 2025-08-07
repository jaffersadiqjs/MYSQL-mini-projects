CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE flights (
    flight_id INT PRIMARY KEY,
    route_id INT,
    aircraft_id INT,
    scheduled_departure DATETIME,
    actual_departure DATETIME
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    customer_id INT,
    flight_id INT,
    booking_date DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
);
CREATE TABLE dim_route (
    route_id INT PRIMARY KEY,
    origin VARCHAR(50),
    destination VARCHAR(50)
);

CREATE TABLE dim_aircraft (
    aircraft_id INT PRIMARY KEY,
    model VARCHAR(50),
    capacity INT
);

CREATE TABLE fact_flights (
    flight_id INT PRIMARY KEY,
    route_id INT,
    aircraft_id INT,
    delay_minutes INT,
    flight_duration INT,
    FOREIGN KEY (route_id) REFERENCES dim_route(route_id),
    FOREIGN KEY (aircraft_id) REFERENCES dim_aircraft(aircraft_id)
);
INSERT INTO fact_flights (flight_id, route_id, aircraft_id, delay_minutes, flight_duration)
SELECT 
    f.flight_id, f.route_id, f.aircraft_id,
    TIMESTAMPDIFF(MINUTE, f.scheduled_departure, f.actual_departure) AS delay_minutes,
    TIMESTAMPDIFF(MINUTE, f.scheduled_departure, f.actual_departure) AS flight_duration
FROM flights f;
-- Average delay by route
SELECT dr.origin, dr.destination, AVG(ff.delay_minutes) AS avg_delay
FROM fact_flights ff
JOIN dim_route dr ON ff.route_id = dr.route_id
GROUP BY dr.origin, dr.destination;

-- Carrier ranking (assume carrier_id in aircraft table)
-- Skipped due to lack of carrier_id in schema; extend as needed.
