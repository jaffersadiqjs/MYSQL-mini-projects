CREATE TABLE guests (
    guest_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE rooms (
    room_id INT PRIMARY KEY,
    room_type VARCHAR(50),
    rate DECIMAL(10,2)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    guest_id INT,
    room_id INT,
    check_in DATE,
    check_out DATE,
    services_used DECIMAL(10,2)
);
CREATE TABLE dim_room_type (
    room_type_id INT PRIMARY KEY,
    type_name VARCHAR(50),
    rate DECIMAL(10,2)
);

CREATE TABLE dim_guest (
    guest_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE dim_room (
    room_id INT PRIMARY KEY,
    room_type_id INT,
    FOREIGN KEY (room_type_id) REFERENCES dim_room_type(room_type_id)
);

CREATE TABLE fact_bookings (
    booking_id INT PRIMARY KEY,
    guest_id INT,
    room_id INT,
    stay_duration INT,
    revenue DECIMAL(10,2)
);
-- Join and compute stay duration + revenue
INSERT INTO fact_bookings (booking_id, guest_id, room_id, stay_duration, revenue)
SELECT 
    booking_id,
    guest_id,
    room_id,
    DATEDIFF(check_out, check_in) AS stay_duration,
    DATEDIFF(check_out, check_in) * (SELECT rate FROM rooms WHERE rooms.room_id = b.room_id) + services_used AS revenue
FROM bookings b;
-- Occupancy by season
-- Assuming season column in time dimension or derived
-- Skipped due to lack of time dimension

-- Profitability by room type
SELECT drt.type_name, AVG(fb.revenue) AS avg_revenue
FROM fact_bookings fb
JOIN dim_room dr ON fb.room_id = dr.room_id
JOIN dim_room_type drt ON dr.room_type_id = drt.room_type_id
GROUP BY drt.type_name;
