-- Table: courses
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    prerequisite_id INT, -- FK to course_id
    type VARCHAR(20) -- 'Required' or 'Elective'
);

-- Table: student_courses
CREATE TABLE student_courses (
    student_id INT,
    course_id INT,
    completion_date DATE
);

-- Recursive: list course paths
WITH RECURSIVE course_paths AS (
    SELECT course_id, course_name, prerequisite_id, 1 AS depth
    FROM courses
    WHERE prerequisite_id IS NULL

    UNION ALL

    SELECT c.course_id, c.course_name, c.prerequisite_id, cp.depth + 1
    FROM courses c
    JOIN course_paths cp ON c.prerequisite_id = cp.course_id
)
SELECT * FROM course_paths;

-- Rank required vs elective
SELECT *,
  RANK() OVER (ORDER BY type DESC) AS priority_rank
FROM courses;

-- Suggest next recommended course using LEAD()
SELECT *,
  LEAD(course_name) OVER (ORDER BY completion_date) AS next_course
FROM (
  SELECT sc.*, c.course_name, c.type
  FROM student_courses sc
  JOIN courses c ON sc.course_id = c.course_id
) AS t;

-- CTE for student course progress
WITH course_progress AS (
    SELECT sc.student_id, c.course_name, sc.completion_date
    FROM student_courses sc
    JOIN courses c ON sc.course_id = c.course_id
)
SELECT * FROM course_progress;
