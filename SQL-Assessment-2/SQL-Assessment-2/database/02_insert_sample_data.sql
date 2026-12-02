USE hcl_sql_assessment;
INSERT INTO Department VALUES (101,'CSE'),(102,'ECE'),(103,'EEE'),(104,'IT');
INSERT INTO Employee VALUES (1,'Ravi',101,45000,'Vijayawada'),(2,'Priya',102,55000,'Hyderabad'),(3,'Kiran',101,60000,'Guntur'),(4,'Sita',103,40000,'Vijayawada'),(5,'Arjun',NULL,35000,'Chennai'),(6,'Meena',104,65000,'Hyderabad');
INSERT INTO Project VALUES (201,'Automation',101,500000),(202,'AI Project',102,800000),(203,'Cloud Migration',104,600000),(204,'Security Testing',101,400000);
SELECT * FROM Department;
SELECT * FROM Employee;
SELECT * FROM Project;
