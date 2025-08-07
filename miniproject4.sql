CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50)
);

CREATE TABLE subjects (
    subject_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50)
);

CREATE TABLE exams (
    exam_id INT PRIMARY KEY,
    student_id INT,
    subject_id INT,
    exam_date DATE,
    score INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);
CREATE TABLE dim_student (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50)
);

CREATE TABLE dim_subject (
    subject_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50)
);

CREATE TABLE dim_time (
    time_id INT PRIMARY KEY,
    date DATE,
    semester VARCHAR(10),
    year INT
);

CREATE TABLE fact_scores (
    exam_id INT PRIMARY KEY,
    time_id INT,
    student_id INT,
    subject_id INT,
    score INT,
    FOREIGN KEY (time_id) REFERENCES dim_time(time_id),
    FOREIGN KEY (student_id) REFERENCES dim_student(student_id),
    FOREIGN KEY (subject_id) REFERENCES dim_subject(subject_id)
);
-- Average Score per Semester
SELECT semester, AVG(score) AS avg_score
FROM fact_scores
JOIN dim_time ON fact_scores.time_id = dim_time.time_id
GROUP BY semester;

-- Failure Rate per Subject
SELECT ds.name, COUNT(*) AS failure_count
FROM fact_scores fs
JOIN dim_subject ds ON fs.subject_id = ds.subject_id
WHERE score < 40
GROUP BY ds.name;
