USE hcl_sql_assessment;
-- Q28
CREATE VIEW HighSalaryEmployees AS SELECT * FROM Employee WHERE Salary>50000;
-- Q29
SELECT * FROM HighSalaryEmployees;
-- Q30
CREATE INDEX idx_city ON Employee(City);
SHOW INDEX FROM Employee;
-- Q31: InnoDB clusters records by primary key; secondary indexes reference it.
-- Q32
CREATE TABLE Employee_Constraints (Employee_ID INT PRIMARY KEY, Employee_Name VARCHAR(50) NOT NULL, Email VARCHAR(100) UNIQUE, Salary DECIMAL(10,2) NOT NULL CHECK (Salary>0), Department_ID INT, FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID));
DESC Employee_Constraints;
-- Q33
CREATE TABLE Cascade_Demo (ID INT PRIMARY KEY, Department_ID INT, FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID) ON DELETE CASCADE);
CREATE TABLE SetNull_Demo (ID INT PRIMARY KEY, Department_ID INT, FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID) ON DELETE SET NULL);
-- Q34: Expected error 1452; intentionally commented out.
-- INSERT INTO Employee VALUES (8,'Test',999,45000,'Hyderabad');
