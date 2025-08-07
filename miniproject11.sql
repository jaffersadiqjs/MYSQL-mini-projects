-- Employee table
CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  name VARCHAR(100),
  manager_id INT
);

-- Promotion history table
CREATE TABLE promotions (
  promo_id INT PRIMARY KEY,
  emp_id INT,
  role VARCHAR(100),
  salary INT,
  promotion_date DATE
);

-- 1. ROW_NUMBER() - Order promotions per employee
SELECT *,
  ROW_NUMBER() OVER (PARTITION BY emp_id ORDER BY promotion_date) AS promo_rank
FROM promotions;

-- 2. LEAD() - Compare current vs next salary and role
SELECT *,
  LEAD(role) OVER (PARTITION BY emp_id ORDER BY promotion_date) AS next_role,
  LEAD(salary) OVER (PARTITION BY emp_id ORDER BY promotion_date) AS next_salary
FROM promotions;

-- 3. Time between promotions
SELECT *,
  DATEDIFF(LEAD(promotion_date) OVER (PARTITION BY emp_id ORDER BY promotion_date), promotion_date) AS days_between
FROM promotions;

-- 4. Recursive Manager Hierarchy
WITH RECURSIVE emp_chain AS (
  SELECT emp_id, name, manager_id, 1 AS level
  FROM employees
  WHERE manager_id IS NULL
  UNION ALL
  SELECT e.emp_id, e.name, e.manager_id, ec.level + 1
  FROM employees e
  JOIN emp_chain ec ON e.manager_id = ec.emp_id
)
SELECT * FROM emp_chain;

-- 5. Fastest promotions
WITH ranked_promotions AS (
  SELECT emp_id, promotion_date,
         RANK() OVER (PARTITION BY emp_id ORDER BY promotion_date) AS rnk
  FROM promotions
)
SELECT emp_id, MIN(DATEDIFF(MAX(promotion_date), MIN(promotion_date))) AS fastest_promotion_duration
FROM promotions
GROUP BY emp_id;
