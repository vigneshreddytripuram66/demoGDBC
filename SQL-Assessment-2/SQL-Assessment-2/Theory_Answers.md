# Theory answers

1. A relational database stores data in related tables. Rows are records, columns are attributes, primary keys identify records and foreign keys reference keys in related tables.
2. A candidate key is a minimal unique identifier. A primary key is the selected candidate key and cannot be NULL. A UNIQUE constraint prevents duplicate non-NULL values; MySQL allows multiple NULL values.
3. Normalization reduces redundancy. 1NF requires atomic values; 2NF removes partial dependencies on candidate keys (separate student details from enrollment); 3NF removes transitive dependencies of non-key attributes (separate department names from employee details).
4. Courses containing Java and SQL in one cell violates 1NF. Use separate rows (1, Ravi, Java) and (1, Ravi, SQL), with a composite key of Student_ID and Course.
5. Referential integrity requires a non-NULL foreign key to reference an existing parent key. Department 999 is rejected with error 1452.
6. Choose an RDBMS for structured related data and reliable transactions, such as banking and employee management.
7. One-to-one: person and passport (simplified). One-to-many: department and employees. Many-to-many: students and courses, connected through an enrollment table.

## Additional theory
- Q30: Indexes can speed selective searches but require storage and maintenance on writes.
- Q31: InnoDB uses a clustered primary key and separate secondary indexes; terminology varies by database.
- Q33: CASCADE deletes matching child rows; SET NULL preserves child rows and clears nullable foreign keys.
- Q34: Invalid non-NULL department keys are rejected.
- Q36: COMMIT saves changes; ROLLBACK undoes uncommitted changes.
- Q37: Atomicity means all or nothing; consistency preserves rules; isolation controls concurrent effects; durability preserves committed changes. A bank transfer illustrates all four.
- Q38: A dirty read reads another transaction's uncommitted changes. READ COMMITTED or stronger isolation prevents it.
- Q39: READ COMMITTED prevents dirty reads; SERIALIZABLE additionally prevents non-repeatable and phantom reads, potentially increasing locking.
- Q40: Roll back an incomplete transaction when an operation fails. Check both transfer updates before committing.
