USE hcl_sql_assessment;
-- Q8: See database/01_create_tables.sql
-- Q9
INSERT INTO Employee VALUES (7,'Anil',101,48000,'Hyderabad');
SELECT * FROM Employee;
-- Q10
UPDATE Employee SET Salary=50000 WHERE Employee_ID=1;
SELECT * FROM Employee;
-- Q11
DELETE FROM Employee WHERE Employee_ID=7;
SELECT * FROM Employee;
-- Q12
SELECT * FROM Employee WHERE Salary>45000;
-- Q13
SELECT * FROM Employee WHERE City IN ('Hyderabad','Vijayawada');
-- Q14
SELECT * FROM Employee WHERE Salary BETWEEN 40000 AND 60000;
-- Q15
SELECT * FROM Employee WHERE Employee_Name LIKE 'P%';
-- Q16
SELECT * FROM Employee WHERE Employee_Name LIKE '%a%';
-- Q17
SELECT * FROM Employee WHERE Department_ID IS NULL;
