# AI-assisted SQL validation (ChatGPT)

Expected results below assume the CRUD script has run. Compare them with your actual MySQL results before submission.

## Q41: Join employee and department
Prompt: Display employee names with department names.
```sql
SELECT E.Employee_Name,D.Department_Name FROM Employee E INNER JOIN Department D ON E.Department_ID=D.Department_ID;
```
Check: matching department keys; five rows expected.

## Q42: Average salary per department
Prompt: Calculate average salary for each department.
```sql
SELECT D.Department_Name,AVG(E.Salary) AS Average_Salary FROM Department D LEFT JOIN Employee E ON D.Department_ID=E.Department_ID GROUP BY D.Department_ID,D.Department_Name;
```
Check: four departments, averages 55000, 55000, 40000, 65000 for CSE, ECE, EEE, IT respectively.

## Q43: Missing GROUP BY
Incorrect: `SELECT Department_ID, AVG(Salary) FROM Employee;`
Corrected:
```sql
SELECT Department_ID,AVG(Salary) FROM Employee GROUP BY Department_ID;
```
Check: five groups including NULL. The original fails with ONLY_FULL_GROUP_BY enabled.

## Q44: Preserve all departments
INNER JOIN excludes unmatched departments. Corrected:
```sql
SELECT D.Department_Name,E.Employee_Name FROM Department D LEFT JOIN Employee E ON D.Department_ID=E.Department_ID;
```
Check: all four departments appear. The sample has no empty department.

## Q45: Above overall average
Prompt: Find employees earning above the overall average.
```sql
SELECT Employee_Name,Salary FROM Employee WHERE Salary>(SELECT AVG(Salary) FROM Employee);
SELECT AVG(Salary) FROM Employee;
```
Check: average 50833.33; Priya, Kiran and Meena qualify.

## Q46: Department summary
Prompt: Show department name, employee count, average and maximum salary.
```sql
SELECT D.Department_Name,COUNT(E.Employee_ID) AS Employee_Count,AVG(E.Salary) AS Average_Salary,MAX(E.Salary) AS Maximum_Salary FROM Department D LEFT JOIN Employee E ON D.Department_ID=E.Department_ID GROUP BY D.Department_ID,D.Department_Name;
```
Expected:
| Department | Count | Average | Maximum |
|---|---:|---:|---:|
| CSE | 2 | 55000 | 60000 |
| ECE | 1 | 55000 | 55000 |
| EEE | 1 | 40000 | 40000 |
| IT | 1 | 65000 | 65000 |

Validation: check requirements, names, join keys, duplicate rows, NULL handling, grouping, execution and understanding. COUNT(Employee_ID) ignores unmatched NULL rows.
