/*
 Name: Shivam Kumar
 Erp id: 11368
 Unit Number: Unit 4
 Question Number: 4.1
 Practical Title: SQL Queries (DDL, DML, Joins, Aggregations, Subqueries)
*/

-- 1. Schema Creation (DDL)
CREATE TABLE Departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(50)
);

CREATE TABLE Employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    job_title VARCHAR(80),
    salary NUMERIC(10, 2) CHECK (salary > 0),
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INT REFERENCES Departments(dept_id)
);

-- 2. Data Insertion (DML)
INSERT INTO Departments (dept_name, location) VALUES
('IT', 'Ranchi'),
('HR', 'Patna'),
('Finance', 'Delhi');

INSERT INTO Employees (emp_name, job_title, salary, hire_date, dept_id) VALUES
('Amit Kumar', 'Software Engineer', 65000.00, '2024-03-10', 1),
('Priya Singh', 'HR Manager', 58000.00, '2023-07-15', 2),
('Rahul Verma', 'Database Admin', 72000.00, '2022-11-01', 1),
('Sneha Gupta', 'Accountant', 50000.00, '2025-01-20', 3),
('Vikash Das', 'Senior Developer', 85000.00, '2021-05-05', 1);

-- 3. JOIN Query: Display employees with their department details
SELECT e.emp_name, e.job_title, e.salary, d.dept_name, d.location
FROM Employees e
INNER JOIN Departments d ON e.dept_id = d.dept_id
ORDER BY e.salary DESC;

-- 4. Aggregation Query: Department-wise employee count & average salary
SELECT d.dept_name,
       COUNT(e.emp_id) AS total_employees,
       ROUND(AVG(e.salary), 2) AS avg_salary,
       MAX(e.salary) AS highest_salary
FROM Departments d
LEFT JOIN Employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
HAVING COUNT(e.emp_id) > 0;

-- 5. Subquery: Employees earning more than the company's average salary
SELECT emp_name, job_title, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees);
