use employees1;
CREATE TABLE departments (
    dept_no  CHAR(4) NOT NULL,
    dept_name VARCHAR(40) NOT NULL,
    PRIMARY KEY (dept_no),
    UNIQUE  KEY (dept_name) 
);

CREATE TABLE dept_emp (
    emp_no INT NOT NULL,
    dept_no CHAR(4) NOT NULL,
    from_date DATE NOT NULL,
    to_date DATE NOT NULL,
    FOREIGN KEY (emp_no)  REFERENCES employees   (emp_no) ,
    FOREIGN KEY (dept_no) REFERENCES departments (dept_no) ,
    PRIMARY KEY (emp_no,dept_no)
);

set sql_safe_updates = 0;
INSERT IGNORE INTO dept_emp (emp_no, dept_no, from_date, to_date)
VALUES
(101, '1',  '2023-01-10', '2024-01-09'),
(102, '2',  '2022-06-15', '2023-06-14'),
(103, '3',  '2023-03-12', '2024-03-11'),
(104, '4',  '2021-09-20', '2022-09-19'),
(105, '5',  '2020-12-01', '2021-11-30'),
(106, '6',  '2022-02-18', '2023-02-17'),
(107, '7',  '2021-05-10', '2022-05-09'),
(108, '8',  '2023-07-01', '2024-06-30'),
(109, '9',  '2023-08-01', '2025-05-31'),
(110, '10', '2023-09-01', '2025-04-30'),
(111, '11', '2023-10-01', '2025-03-31'),
(112, '12', '2023-11-01', '2025-02-28'),
(113, '13', '2023-12-01', '2025-01-31'),
(114, '14', '2024-01-01', '2025-12-31'),
(115, '15', '2024-02-01', '2025-11-30'),
(116, '16', '2024-03-01', '2025-10-31'),
(117, '17', '2024-04-01', '2025-09-30'),
(118, '18', '2024-05-01', '2025-08-31'),
(119, '19', '2024-06-01', '2025-07-31'),
(120, '20', '2024-07-01', '2025-06-30'),
(121, '21', '2024-08-01', '2025-05-31'),
(122, '22', '2024-09-01', '2025-04-30'),
(123, '23', '2024-10-01', '2025-03-31'),
(124, '24', '2024-11-01', '2025-02-28'),
(125, '25', '2024-12-01', '2025-01-31'),
(126, '26', '2025-01-01', '2026-12-31'),
(127, '27', '2025-02-01', '2026-11-30'),
(128, '28', '2025-03-01', '2026-10-31'),
(129, '29', '2025-04-01', '2026-09-30'),
(130, '30', '2025-05-01', '2026-08-31');

CREATE TABLE titles (
    emp_no INT NOT NULL,
    title VARCHAR(50) NOT NULL,
    from_date DATE NOT NULL,
    to_date DATE,
    FOREIGN KEY (emp_no) REFERENCES employees (emp_no) ON DELETE CASCADE,
    PRIMARY KEY (emp_no,title, from_date)
); 

INSERT INTO titles (emp_no, title, from_date, to_date) VALUES
(101, 'Junior Engineer', '2021-01-01', '2022-12-31'),
(102, 'Junior Engineer', '2021-02-01', '2022-12-31'),
(103, 'Junior Engineer', '2021-03-01', '2022-12-31'),
(104, 'Junior Engineer', '2021-04-01', '2022-12-31'),
(105, 'Junior Engineer', '2021-05-01', '2022-12-31'),
(106, 'Engineer', '2022-01-01', '2023-12-31'),
(107, 'Engineer', '2022-02-01', '2023-12-31'),
(108, 'Engineer', '2022-03-01', '2023-12-31'),
(109, 'Engineer', '2022-04-01', '2023-12-31'),
(110, 'Engineer', '2022-05-01', '2023-12-31'),
(111, 'Senior Engineer', '2023-01-01', '2024-12-31'),
(112, 'Senior Engineer', '2023-02-01', '2024-12-31'),
(113, 'Senior Engineer', '2023-03-01', '2024-12-31'),
(114, 'Senior Engineer', '2023-04-01', '2024-12-31'),
(115, 'Senior Engineer', '2023-05-01', '2024-12-31'),
(116, 'Assistant Manager', '2024-01-01', '2025-12-31'),
(117, 'Assistant Manager', '2024-02-01', '2025-12-31'),
(118, 'Assistant Manager', '2024-03-01', '2025-12-31'),
(119, 'Assistant Manager', '2024-04-01', '2025-12-31'),
(120, 'Assistant Manager', '2024-05-01', '2025-12-31'),
(121, 'Manager', '2025-01-01', NULL),
(122, 'Manager', '2025-02-01', NULL),
(123, 'Manager', '2025-03-01', NULL),
(124, 'Manager', '2025-04-01', NULL),
(125, 'Manager', '2025-05-01', NULL),
(126, 'Senior Manager', '2026-01-01', NULL),
(127, 'Senior Manager', '2026-02-01', NULL),
(128, 'Senior Manager', '2026-03-01', NULL),
(129, 'Senior Manager', '2026-04-01', NULL),
(130, 'Senior Manager', '2026-05-01', NULL);

select * from employees;
select * from salaries;
select * from dept_emp;
select * from departments;
select * from titles;

-- Joins -- 
-- Employee Department mapping -- 
SELECT  
    e.emp_no,
    CONCAT(e.first_name, ' ', e.last_name) AS name,
    d.dept_name
FROM employees e
RIGHT JOIN dept_emp de ON e.emp_no = de.emp_no
RIGHT JOIN departments d ON de.dept_no = d.dept_no
WHERE de.to_date > CURDATE()
LIMIT 5;

SELECT
    e.emp_no,
    CONCAT(e.first_name, ' ', e.last_name) AS name,
    d.dept_no,
    d.dept_name
FROM employees e
Left JOIN dept_emp de
    ON e.emp_no = de.emp_no
left JOIN departments d
    ON de.dept_no = d.dept_no
WHERE de.to_date > CURDATE();


-- UNION -- 
SELECT
    e.emp_no,
    CONCAT(e.first_name, ' ', e.last_name) AS name,
    d.dept_no,
    d.dept_name
FROM employees e
LEFT JOIN dept_emp de
    ON e.emp_no = de.emp_no
LEFT JOIN departments d
    ON de.dept_no = d.dept_no
WHERE de.to_date > CURDATE()
UNION 
SELECT  
    e.emp_no,
    CONCAT(e.first_name, ' ', e.last_name) AS name,
    d.dept_no,
    d.dept_name
FROM employees e
RIGHT JOIN dept_emp de
    ON e.emp_no = de.emp_no
RIGHT JOIN departments d
    ON de.dept_no = d.dept_no
WHERE de.to_date > CURDATE();

-- Correlated subquery -- 
SELECT  
    e.emp_no,
    e.first_name,
    (
        SELECT s.salary
        FROM salaries s
        WHERE s.emp_no = e.emp_no
    ) AS current_salary
FROM employees e
WHERE e.emp_no BETWEEN 101 AND 110;

-- Duplicate handling -- 
SELECT 
    title
FROM titles
WHERE from_date > CURDATE();

select distinct title from titles where from_date > curdate();

-- Join performance Optimization --
CREATE INDEX idx_emp_dept
ON dept_emp (emp_no,dept_no, to_date);

-- Correct Join --
SELECT *
FROM employees e
left JOIN dept_emp de ON e.emp_no = de.emp_no;


-- Null Issue --
SELECT e.emp_no, d.dept_name
FROM employees e
LEFT JOIN dept_emp de ON e.emp_no = de.emp_no
LEFT JOIN departments d ON de.dept_no = d.dept_no where d.dept_name is null;

-- Handling Nulls --
SELECT  
    e.emp_no,
    COALESCE(d.dept_name, 'Unassigned') AS dept_name
FROM employees e
LEFT JOIN dept_emp de ON e.emp_no = de.emp_no
LEFT JOIN departments d ON de.dept_no = d.dept_no; 




