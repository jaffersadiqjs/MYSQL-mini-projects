-- Table: documents
CREATE TABLE documents (
    doc_id INT,
    version_no INT,
    doc_title VARCHAR(100),
    content TEXT,
    parent_doc_id INT, -- for dependency tracing
    modified_date DATETIME
);

-- ROW_NUMBER to list versions
SELECT *,
  ROW_NUMBER() OVER (PARTITION BY doc_id ORDER BY version_no DESC) AS version_rank
FROM documents;

-- LAG to compare content changes
SELECT *,
  LAG(content) OVER (PARTITION BY doc_id ORDER BY version_no) AS prev_content
FROM documents;

-- Recursive: trace dependencies
WITH RECURSIVE doc_dependencies AS (
    SELECT doc_id, doc_title, parent_doc_id, 1 AS depth
    FROM documents
    WHERE parent_doc_id IS NULL

    UNION ALL

    SELECT d.doc_id, d.doc_title, d.parent_doc_id, dd.depth + 1
    FROM documents d
    JOIN doc_dependencies dd ON d.parent_doc_id = dd.doc_id
)
SELECT * FROM doc_dependencies;

-- CTE to filter current (latest) versions
WITH ranked_docs AS (
    SELECT *,
      ROW_NUMBER() OVER (PARTITION BY doc_id ORDER BY version_no DESC) AS rn
    FROM documents
)
SELECT * FROM ranked_docs WHERE rn = 1;

-- CTE to filter outdated versions
WITH ranked_docs AS (
    SELECT *,
      ROW_NUMBER() OVER (PARTITION BY doc_id ORDER BY version_no DESC) AS rn
    FROM documents
)
SELECT * FROM ranked_docs WHERE rn > 1;
