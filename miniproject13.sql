-- Grades table
CREATE TABLE grades (
  student_id INT,
  subject VARCHAR(100),
  semester INT,
  marks INT
);

-- 1. RANK per subject
SELECT *,
  RANK() OVER (PARTITION BY subject ORDER BY marks DESC) AS subject_rank
FROM grades;

-- 2. ROW_NUMBER for attempts
SELECT *,
  ROW_NUMBER() OVER (PARTITION BY student_id, subject ORDER BY semester) AS attempt_no
FROM grades;

-- 3. LEAD/LAG to compare marks
SELECT *,
  marks - LAG(marks) OVER (PARTITION BY student_id, subject ORDER BY semester) AS diff_prev,
  LEAD(marks) OVER (PARTITION BY student_id, subject ORDER BY semester) - marks AS diff_next
FROM grades;

-- 4. CTE for subject-wise average
WITH subject_avg AS (
  SELECT subject, AVG(marks) AS avg_marks
  FROM grades
  GROUP BY subject
)
SELECT * FROM subject_avg;

-- 5. Recursive course prereq navigation
CREATE TABLE courses (
  course_id VARCHAR(10),
  name VARCHAR(100),
  prereq_id VARCHAR(10)
);

WITH RECURSIVE prereq_tree AS (
  SELECT course_id, name, prereq_id
  FROM courses
  WHERE prereq_id IS NULL
  UNION ALL
  SELECT c.course_id, c.name, c.prereq_id
  FROM courses c
  JOIN prereq_tree pt ON c.prereq_id = pt.course_id
)
SELECT * FROM prereq_tree;
