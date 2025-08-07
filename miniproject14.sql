-- Categories table
CREATE TABLE categories (
  category_id INT,
  name VARCHAR(100),
  parent_id INT
);

-- Products table
CREATE TABLE products (
  product_id INT,
  name VARCHAR(100),
  category_id INT,
  available BOOLEAN
);

-- 1. Recursive category tree
WITH RECURSIVE cat_tree AS (
  SELECT category_id, name, parent_id, 1 AS level
  FROM categories
  WHERE parent_id IS NULL
  UNION ALL
  SELECT c.category_id, c.name, c.parent_id, ct.level + 1
  FROM categories c
  JOIN cat_tree ct ON c.parent_id = ct.category_id
)
SELECT * FROM cat_tree;

-- 2. Rank categories by product count
SELECT category_id,
  COUNT(*) AS product_count,
  RANK() OVER (ORDER BY COUNT(*) DESC) AS rank
FROM products
GROUP BY category_id;

-- 3. Track category movement (assume timestamped logs)
CREATE TABLE category_movements (
  product_id INT,
  category_id INT,
  changed_on DATE
);

SELECT *,
  LAG(category_id) OVER (PARTITION BY product_id ORDER BY changed_on) AS prev_category
FROM category_movements;

-- 4. Availability report with CTE
WITH available_products AS (
  SELECT * FROM products WHERE available = TRUE
)
SELECT c.name AS category_name, COUNT(ap.product_id) AS available_count
FROM categories c
JOIN available_products ap ON c.category_id = ap.category_id
GROUP BY c.name;
