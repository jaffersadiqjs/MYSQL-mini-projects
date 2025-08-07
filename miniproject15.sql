-- Order Events table
CREATE TABLE order_events (
  customer_id INT,
  order_id INT,
  event VARCHAR(100),
  event_time DATETIME
);

-- 1. ROW_NUMBER to order events
SELECT *,
  ROW_NUMBER() OVER (PARTITION BY customer_id, order_id ORDER BY event_time) AS event_step
FROM order_events;

-- 2. LAG to calculate time between steps
SELECT *,
  TIMESTAMPDIFF(MINUTE, LAG(event_time) OVER (PARTITION BY customer_id, order_id ORDER BY event_time), event_time) AS time_diff
FROM order_events;

-- 3. Recursive state hierarchy (if needed)
CREATE TABLE order_states (
  state_id INT,
  name VARCHAR(100),
  parent_id INT
);

WITH RECURSIVE state_tree AS (
  SELECT state_id, name, parent_id
  FROM order_states
  WHERE parent_id IS NULL
  UNION ALL
  SELECT s.state_id, s.name, s.parent_id
  FROM order_states s
  JOIN state_tree st ON s.parent_id = st.state_id
)
SELECT * FROM state_tree;

-- 4. Rank customers with most frequent orders
CREATE TABLE orders (
  order_id INT,
  customer_id INT,
  order_date DATE
);

SELECT customer_id,
  COUNT(*) AS total_orders,
  RANK() OVER (ORDER BY COUNT(*) DESC) AS freq_rank
FROM orders
GROUP BY customer_id;
