-- Table: product_sales
CREATE TABLE product_sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    product_name VARCHAR(100),
    quantity INT,
    sale_date DATE
);

-- Weekly top charts with RANK
SELECT *, 
  RANK() OVER (PARTITION BY WEEK(sale_date) ORDER BY quantity DESC) AS weekly_rank,
  DENSE_RANK() OVER (PARTITION BY WEEK(sale_date) ORDER BY quantity DESC) AS weekly_dense_rank
FROM product_sales;

-- LAG: Previous week's rank
WITH weekly_ranks AS (
    SELECT product_id, product_name, WEEK(sale_date) AS sale_week,
      RANK() OVER (PARTITION BY WEEK(sale_date) ORDER BY quantity DESC) AS current_rank
    FROM product_sales
)
SELECT *,
  LAG(current_rank) OVER (PARTITION BY product_id ORDER BY sale_week) AS previous_rank
FROM weekly_ranks;

-- CTE to track performance
WITH product_performance AS (
    SELECT product_id, product_name, sale_date, SUM(quantity) AS total_qty
    FROM product_sales
    GROUP BY product_id, product_name, sale_date
)
SELECT * FROM product_performance;
