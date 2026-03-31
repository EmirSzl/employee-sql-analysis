-- After-hours failed logins
SELECT *
FROM log_in_attempts
WHERE login_time > '18:00:00' AND success = 0;

-- Failed login count per user
SELECT username, COUNT(*) AS failed_attempts
FROM log_in_attempts
WHERE success = 0
GROUP BY username;

-- Marketing employees in East offices
SELECT *
FROM employees
WHERE department = 'Marketing' AND office LIKE 'East%';

-- Finance or Sales employees
SELECT *
FROM employees
WHERE department IN ('Finance', 'Sales');

-- Employees not in IT
SELECT *
FROM employees
WHERE NOT department = 'Information Technology';

-- Event ID range
SELECT event_id, username, login_date
FROM log_in_attempts
WHERE event_id BETWEEN 100 AND 105;

-- Employee + machine operating system
SELECT e.username, e.department, m.operating_system
FROM employees e
JOIN machines m
ON e.device_id = m.device_id;

-- Operating system distribution
SELECT operating_system, COUNT(*) AS total
FROM machines
GROUP BY operating_system;

-- Failed login percentage
SELECT 
    COUNT(CASE WHEN success = 0 THEN 1 END) * 100 / COUNT(*) AS failure_rate
FROM log_in_attempts;