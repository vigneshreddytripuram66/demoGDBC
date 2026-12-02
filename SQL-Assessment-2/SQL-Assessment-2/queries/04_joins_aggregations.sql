USE hcl_sql_assessment;
-- Q18
SELECT E.Employee_Name,D.Department_Name FROM Employee E INNER JOIN Department D ON E.Department_ID=D.Department_ID;
-- Q19
SELECT E.Employee_Name,D.Department_Name FROM Employee E LEFT JOIN Department D ON E.Department_ID=D.Department_ID;
-- Q20
SELECT E.Employee_Name,D.Department_Name FROM Employee E RIGHT JOIN Department D ON E.Department_ID=D.Department_ID;
-- Q21
SELECT E.Employee_ID,E.Employee_Name,D.Department_ID,D.Department_Name FROM Employee E LEFT JOIN Department D ON E.Department_ID=D.Department_ID
UNION
SELECT E.Employee_ID,E.Employee_Name,D.Department_ID,D.Department_Name FROM Employee E RIGHT JOIN Department D ON E.Department_ID=D.Department_ID;
-- Q22
SELECT D.Department_Name,COUNT(E.Employee_ID) AS Employee_Count FROM Department D LEFT JOIN Employee E ON D.Department_ID=E.Department_ID GROUP BY D.Department_ID,D.Department_Name;
-- Q23
SELECT D.Department_Name,AVG(E.Salary) AS Average_Salary FROM Department D LEFT JOIN Employee E ON D.Department_ID=E.Department_ID GROUP BY D.Department_ID,D.Department_Name;
-- Q24
SELECT D.Department_Name,COUNT(E.Employee_ID) AS Employee_Count FROM Department D INNER JOIN Employee E ON D.Department_ID=E.Department_ID GROUP BY D.Department_ID,D.Department_Name HAVING COUNT(E.Employee_ID)>1;
-- Q25
SELECT MAX(Salary) AS Maximum_Salary,MIN(Salary) AS Minimum_Salary FROM Employee;
-- Q26
SELECT D.Department_Name,SUM(E.Salary) AS Total_Salary FROM Department D LEFT JOIN Employee E ON D.Department_ID=E.Department_ID GROUP BY D.Department_ID,D.Department_Name;
-- Q27
SELECT D.Department_Name,COUNT(E.Employee_ID) AS Employee_Count FROM Department D LEFT JOIN Employee E ON D.Department_ID=E.Department_ID AND E.Salary>50000 GROUP BY D.Department_ID,D.Department_Name;
