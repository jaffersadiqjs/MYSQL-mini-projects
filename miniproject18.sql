-- Table: employees
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    manager_id INT
);

-- Recursive: organization tree
WITH RECURSIVE org_chart AS (
    SELECT emp_id, emp_name, manager_id, 1 AS level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT e.emp_id, e.emp_name, e.manager_id, oc.level + 1
    FROM employees e
    JOIN org_chart oc ON e.manager_id = oc.emp_id
)
SELECT * FROM org_chart;

-- Row number for direct reports
SELECT manager_id, emp_id,
  ROW_NUMBER() OVER (PARTITION BY manager_id ORDER BY emp_name) AS report_order
FROM employees
WHERE manager_id IS NOT NULL;

-- Rank managers by number of subordinates
SELECT manager_id,
  COUNT(*) AS team_size,
  RANK() OVER (ORDER BY COUNT(*) DESC) AS manager_rank
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY manager_id;

-- Compare leadership changes
SELECT *,
  LAG(manager_id) OVER (ORDER BY emp_id) AS prev_manager,
  LEAD(manager_id) OVER (ORDER BY emp_id) AS next_manager
FROM employees;
