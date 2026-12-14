CREATE DATABASE employee;
USE employee;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE location (
    location_id INT PRIMARY KEY,
    location VARCHAR(30)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M','F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id),

    FOREIGN KEY (location_id)
    REFERENCES location(location_id)
);

SHOW TABLES;
DESC departments;
DESC location;
DESC employees;

ALTER TABLE employees
ADD email VARCHAR(100);
DESC employees;
ALTER TABLE employees
MODIFY designation VARCHAR(255);
ALTER TABLE employees
DROP COLUMN age;
DESC employees;

RENAME TABLE departments TO Departments_Info;
RENAME TABLE location TO Locations;
SHOW TABLES;

TRUNCATE TABLE employees;
SELECT * FROM employees;
DROP TABLE employees;
DROP DATABASE employee;

CREATE DATABASE employee;
USE employee;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location VARCHAR(30)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M','F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),
    FOREIGN KEY (location_id)
    REFERENCES Location(location_id)
);

SHOW TABLES;
DESC Departments;
DESC Location;
DESC Employees;

ALTER TABLE Departments
ADD CONSTRAINT uq_department_name UNIQUE (department_name);
ALTER TABLE Departments
MODIFY department_name VARCHAR(100) NOT NULL;
DESC Departments;

ALTER TABLE Location
MODIFY location_id INT AUTO_INCREMENT;
DESC Location;
SHOW CREATE TABLE Location;
ALTER TABLE location
MODIFY COLUMN location_id INT NOT NULL AUTO_INCREMENT;
ALTER TABLE Employees
DROP FOREIGN KEY fk_location;
ALTER TABLE Location
MODIFY COLUMN location_id INT NOT NULL AUTO_INCREMENT;
ALTER TABLE Employees
ADD CONSTRAINT fk_location
FOREIGN KEY (location_id)
REFERENCES Location(location_id);
DESC Location;

DESC Employees;
ALTER TABLE Employees
MODIFY employee_name VARCHAR(50) NOT NULL;
ALTER TABLE Employees
MODIFY gender ENUM('M','F');
ALTER TABLE Employees
ADD CONSTRAINT chk_employee_age
CHECK (age >= 18);
ALTER TABLE Employees
MODIFY hire_date DATE DEFAULT (CURRENT_DATE);
ALTER TABLE Employees
ADD CONSTRAINT fk_location
FOREIGN KEY (location_id)
REFERENCES Location(location_id);
SHOW CREATE TABLE Employees;
DESC Employees;
SHOW CREATE TABLE Location;
ALTER TABLE Location
ADD CONSTRAINT uq_location UNIQUE (location);
ALTER TABLE Location
MODIFY location VARCHAR(30) NOT NULL;

DESC Departments;
DESC Location;
DESC Employees;
SHOW CREATE TABLE Departments;
SHOW CREATE TABLE Location;
SHOW CREATE TABLE Employees;