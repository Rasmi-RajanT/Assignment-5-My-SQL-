-- 1. CREATE DATABASE
CREATE DATABASE employee;
-- SELECT DATABASE
USE employee;

-- CREATE TABLES
-- CREATE DEPARTMENTS TABLE
CREATE TABLE departments(department_id INT PRIMARY KEY, department_name VARCHAR(100));
-- CREATE LOCATION TABLE
CREATE TABLE location(location_id INT PRIMARY KEY, location VARCHAR(30));
-- CREATE employees table
CREATE TABLE employees(employee_id INT PRIMARY KEY, employee_name VARCHAR(50), 
gender ENUM('M','F'), age INT, hire_date DATE, 
designation VARCHAR(100), department_id INT, location_id INT, salary DECIMAL(10,2));

-- 2.ALTER
-- ADD NEW COLUMN EMAIL TO EMPLOYEES TABLE
ALTER TABLE employees ADD email VARCHAR(50);
-- MODIFY THE DATA TYPE OF DESIGNATION COLUMN
ALTER TABLE employees MODIFY designation VARCHAR(200);
-- DROP COLUMN
ALTER TABLE employees DROP COLUMN age;
-- RENAME COLUMN
ALTER TABLE employees RENAME COLUMN hire_date to date_of_joining;

-- 3. RENAME TABLE
RENAME TABLE departments to department_info;
RENAME TABLE location to locations;

-- 4. TRUNCATE
TRUNCATE TABLE employees;

-- 5. DROP
DROP TABLE employees;
DROP DATABASE employee;

-- 6. RECREATE

CREATE DATABASE employee;
USE employee;

CREATE TABLE departments(department_id INT PRIMARY KEY, department_name VARCHAR(100) NOT NULL UNIQUE);

CREATE TABLE location(location_id INT AUTO_INCREMENT PRIMARY KEY, location VARCHAR(30) NOT NULL UNIQUE);

CREATE TABLE employees(employee_id INT PRIMARY KEY, employee_name VARCHAR(50) NOT NULL, 
gender ENUM('M','F'), age INT CHECK(age>=18), hire_date DATE DEFAULT(CURRENT_DATE), 
designation VARCHAR(100), department_id INT, location_id INT, salary DECIMAL(10,2), FOREIGN KEY(department_id)
REFERENCES departments(department_id), FOREIGN KEY(location_id)
REFERENCES location(location_id));









