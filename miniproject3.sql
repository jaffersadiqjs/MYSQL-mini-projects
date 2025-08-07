CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    gender VARCHAR(10)
);

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50)
);

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    check_in_time TIME,
    check_out_time TIME,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);
CREATE TABLE dim_time (
    time_id INT PRIMARY KEY,
    date DATE,
    day VARCHAR(10),
    month VARCHAR(10),
    year INT
);

CREATE TABLE dim_doctor (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50)
);

CREATE TABLE dim_patient (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    gender VARCHAR(10)
);

CREATE TABLE fact_visits (
    visit_id INT PRIMARY KEY,
    time_id INT,
    doctor_id INT,
    patient_id INT,
    wait_time INT,
    FOREIGN KEY (time_id) REFERENCES dim_time(time_id),
    FOREIGN KEY (doctor_id) REFERENCES dim_doctor(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES dim_patient(patient_id)
);
-- Average Wait Time per Doctor
SELECT dd.name, AVG(wait_time) AS avg_wait
FROM fact_visits fv
JOIN dim_doctor dd ON fv.doctor_id = dd.doctor_id
GROUP BY dd.name;

-- Department-wise Visits
SELECT dd.department, COUNT(*) AS total_visits
FROM fact_visits fv
JOIN dim_doctor dd ON fv.doctor_id = dd.doctor_id
GROUP BY dd.department;
