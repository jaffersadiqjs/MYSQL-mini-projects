-- Sales table
CREATE TABLE sales (
  id INT,
  region VARCHAR(100),
  state VARCHAR(100),
  city VARCHAR(100),
  amount DECIMAL(10,2),
  sale_date DATE
);

-- 1. WITH RECURSIVE - Location Hierarchy (simplified example)
WITH RECURSIVE locations AS (
  SELECT region, state, city FROM sales GROUP BY region, state, city
)
SELECT * FROM locations;

-- 2. Weekly & Monthly sales CTEs
WITH weekly_sales AS (
  SELECT region, WEEK(sale_date) AS week, SUM(amount) AS total
  FROM sales
  GROUP BY region, WEEK(sale_date)
),
monthly_sales AS (
  SELECT region, MONTH(sale_date) AS month, SUM(amount) AS total
  FROM sales
  GROUP BY region, MONTH(sale_date)
)
SELECT * FROM weekly_sales UNION ALL SELECT * FROM monthly_sales;

-- 3. Rank regions by sales
SELECT region,
  RANK() OVER (ORDER BY SUM(amount) DESC) AS region_rank,
  DENSE_RANK() OVER (ORDER BY SUM(amount) DESC) AS dense_region_rank
FROM sales
GROUP BY region;

-- 4. LAG to compare weekly revenue
WITH sales_week AS (
  SELECT region, WEEK(sale_date) AS week, SUM(amount) AS revenue
  FROM sales
  GROUP BY region, WEEK(sale_date)
)
SELECT *,
  revenue - LAG(revenue) OVER (PARTITION BY region ORDER BY week) AS diff_from_last_week
FROM sales_week;

-- 5. Flag top-performing regions
WITH region_total AS (
  SELECT region, SUM(amount) AS total
  FROM sales
  GROUP BY region
)
SELECT *,
  CASE WHEN RANK() OVER (ORDER BY total DESC) <= 3 THEN 'Top' ELSE 'Normal' END AS performance
FROM region_total;
