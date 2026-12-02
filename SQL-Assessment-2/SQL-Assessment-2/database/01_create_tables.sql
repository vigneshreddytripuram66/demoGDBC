CREATE DATABASE IF NOT EXISTS hcl_sql_assessment;
USE hcl_sql_assessment;
CREATE TABLE Department (Department_ID INT PRIMARY KEY, Department_Name VARCHAR(50) NOT NULL);
CREATE TABLE Employee (Employee_ID INT PRIMARY KEY, Employee_Name VARCHAR(50) NOT NULL, Department_ID INT, Salary DECIMAL(10,2) NOT NULL CHECK (Salary > 0), City VARCHAR(50), FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID));
CREATE TABLE Project (Project_ID INT PRIMARY KEY, Project_Name VARCHAR(100) NOT NULL, Department_ID INT, Budget DECIMAL(12,2), FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID));
SHOW TABLES;
