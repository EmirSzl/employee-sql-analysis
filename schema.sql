CREATE TABLE employees (
    employee_id INT,
    device_id VARCHAR(20),
    username VARCHAR(50),
    department VARCHAR(50),
    office VARCHAR(50)
);

CREATE TABLE machines (
    device_id VARCHAR(20),
    operating_system VARCHAR(20)
);

CREATE TABLE log_in_attempts (
    event_id INT,
    username VARCHAR(50),
    login_date DATE,
    login_time TIME,
    success BOOLEAN
);