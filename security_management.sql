
CREATE DATABASE IF NOT EXISTS company_security;
USE company_security;

-- 1. Setup the database
CREATE TABLE IF NOT EXISTS departments (
	department_id	INT PRIMARY KEY AUTO_INCREMENT,
    department_name	VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS employees (
	emp_id			INT AUTO_INCREMENT PRIMARY KEY,
    name			VARCHAR(40) NOT NULL,
    position		VARCHAR(30) NOT NULL,
    salary			DECIMAL(10,2) NOT NULL,
    department_id	INT NOT NULL,
    
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- 2. Insert data into tables
INSERT INTO departments(department_name)
VALUES ('Engineering'), ('Human Resources'), ('Security');

INSERT INTO employees (name, position, salary, department_id) VALUES
  ('Alice Johnson',   'Software Engineer',     105000.00, 1),
  ('Brian Lee',       'DevOps Engineer',        98000.00, 1),
  ('Carla Gomez',     'HR Generalist',          72000.00, 2),
  ('David Chen',      'Security Analyst',       88000.00, 3),
  ('Elena Petrova',   'Security Engineer',     112000.00, 3);

-- 3. Create users with passwords
CREATE USER IF NOT EXISTS 'hr_user'@'localhost' IDENTIFIED BY 'HrSecurePass!';
CREATE USER IF NOT EXISTS 'manager_user'@'%' IDENTIFIED BY 'ManagerSecurePass!';
CREATE USER IF NOT EXISTS 'staff_user'@'localhost' IDENTIFIED BY 'StaffSecurePass!';

-- 4. Create Roles and Assign Permissions
CREATE ROLE IF NOT EXISTS HR_ROLE;
CREATE ROLE IF NOT EXISTS MANAGER_ROLE;
CREATE ROLE IF NOT EXISTS STAFF_ROLE;

GRANT SELECT, UPDATE 			ON company_security.employees TO HR_ROLE;
GRANT SELECT 					ON company_security.employees TO MANAGER_ROLE;
GRANT SELECT, INSERT, UPDATE 	ON company_security.departments TO MANAGER_ROLE;
GRANT SELECT 					ON company_security.departments TO STAFF_ROLE;

# Assign roles to users
GRANT 'HR_ROLE'      TO 'hr_user'@'localhost';
GRANT 'MANAGER_ROLE' TO 'manager_user'@'%';
GRANT 'STAFF_ROLE'   TO 'staff_user'@'localhost';

SET DEFAULT ROLE 'HR_ROLE'      TO 'hr_user'@'localhost';
SET DEFAULT ROLE 'MANAGER_ROLE' TO 'manager_user'@'%';
SET DEFAULT ROLE 'STAFF_ROLE'   TO 'staff_user'@'localhost';

-- 5. Create Views for Restricted Access
CREATE OR REPLACE VIEW view_employee_salaries AS 
SELECT name, salary FROM employees;

CREATE OR REPLACE VIEW view_department_names AS 
SELECT department_name FROM departments;

CREATE OR REPLACE VIEW view_engineering_team AS
SELECT e.emp_id, e.name, e.position
FROM employees e JOIN departments d ON e.department_id = d.department_id
WHERE d.department_name = 'Engineering';

-- 6. Grant View Access to Roles
GRANT SELECT ON company_security.view_employee_salaries  TO 'HR_ROLE';
GRANT SELECT ON company_security.view_department_names   TO 'MANAGER_ROLE';
GRANT SELECT ON company_security.view_engineering_team   TO 'STAFF_ROLE';

-- 7. Revoke Direct Access to Tables
REVOKE SELECT ON company_security.employees FROM 'HR_ROLE';
REVOKE SELECT ON company_security.employees FROM 'MANAGER_ROLE';
REVOKE SELECT ON company.departments FROM 'HR_ROLE';
REVOKE SELECT ON company.departments FROM 'MANAGER_ROLE';

# verify privileges for each role
SHOW GRANTS FOR 'HR_ROLE';
SHOW GRANTS FOR 'MANAGER_ROLE';
SHOW GRANTS FOR 'STAFF_ROLE';

-- 8. Demonstrate User Queries:




