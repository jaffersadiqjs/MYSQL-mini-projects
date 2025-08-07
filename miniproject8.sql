CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE shows (
    show_id INT PRIMARY KEY,
    movie_id INT,
    theater_id INT,
    show_time DATETIME
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    customer_id INT,
    show_id INT,
    tickets INT,
    amount DECIMAL(10,2)
);
CREATE TABLE dim_movie (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50)
);

CREATE TABLE dim_time (
    time_id INT PRIMARY KEY,
    show_date DATE,
    show_hour INT
);

CREATE TABLE dim_customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE fact_bookings (
    booking_id INT PRIMARY KEY,
    movie_id INT,
    time_id INT,
    customer_id INT,
    tickets INT,
    amount DECIMAL(10,2)
);
-- Assume transformation of timestamps and currencies done before insert
-- Occupancy by movie
SELECT dm.title, SUM(fb.tickets) AS total_tickets
FROM fact_bookings fb
JOIN dim_movie dm ON fb.movie_id = dm.movie_id
GROUP BY dm.title;

-- Genre trend analysis
SELECT dm.genre, SUM(fb.tickets) AS total_tickets
FROM fact_bookings fb
JOIN dim_movie dm ON fb.movie_id = dm.movie_id
GROUP BY dm.genre;
