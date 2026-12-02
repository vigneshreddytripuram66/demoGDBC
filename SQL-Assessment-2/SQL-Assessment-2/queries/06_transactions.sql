USE hcl_sql_assessment;
-- Q35
CREATE TABLE Accounts (Account_ID INT PRIMARY KEY, Account_Name VARCHAR(50), Balance DECIMAL(12,2) NOT NULL CHECK (Balance>=0)) ENGINE=InnoDB;
INSERT INTO Accounts VALUES (1,'Account A',20000),(2,'Account B',10000);
START TRANSACTION;
UPDATE Accounts SET Balance=Balance-5000 WHERE Account_ID=1;
UPDATE Accounts SET Balance=Balance+5000 WHERE Account_ID=2;
COMMIT;
SELECT * FROM Accounts;
-- Q36
START TRANSACTION;
UPDATE Accounts SET Balance=Balance-2000 WHERE Account_ID=1;
SELECT * FROM Accounts;
ROLLBACK;
SELECT * FROM Accounts;
-- Q37: ACID: atomicity, consistency, isolation, durability.
-- Q38
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
-- Q39
SELECT @@transaction_isolation;
-- Q40
START TRANSACTION;
UPDATE Accounts SET Balance=Balance-3000 WHERE Account_ID=1;
SELECT * FROM Accounts;
ROLLBACK;
SELECT * FROM Accounts;
