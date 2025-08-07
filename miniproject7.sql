CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    branch_id INT
);

CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2),
    status VARCHAR(20)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    loan_id INT,
    payment_date DATE,
    amount_paid DECIMAL(10,2)
);

CREATE TABLE branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(100)
);
CREATE TABLE dim_branch (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(100)
);

CREATE TABLE dim_customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    branch_id INT,
    FOREIGN KEY (branch_id) REFERENCES dim_branch(branch_id)
);

CREATE TABLE dim_loan (
    loan_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id)
);

CREATE TABLE fact_payments (
    payment_id INT PRIMARY KEY,
    loan_id INT,
    payment_date DATE,
    amount_paid DECIMAL(10,2),
    FOREIGN KEY (loan_id) REFERENCES dim_loan(loan_id)
);
-- Transform repayment status or amount summary could be added here
-- Skipped for brevity
-- Default rate by branch
SELECT db.branch_name,
       COUNT(CASE WHEN dl.status = 'default' THEN 1 END) / COUNT(*) AS default_rate
FROM dim_loan dl
JOIN dim_customer dc ON dl.customer_id = dc.customer_id
JOIN dim_branch db ON dc.branch_id = db.branch_id
GROUP BY db.branch_name;

-- Loan product performance
-- Could be based on repayment frequency or success rate
