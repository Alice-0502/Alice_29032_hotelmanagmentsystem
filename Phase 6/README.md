\# PHASE VI: ADVANCED PROGRAMMING AND DATABASE AUDITING



\## Hotel Management System



\*\*Student:\*\* UMUTONI HIGIRO Alice  

\*\*Student ID:\*\* 29032  

\*\*Course:\*\* INSY 8311 – Database Development with PL/SQL  

\*\*Instructor:\*\* Eric Maniraguha  

\*\*Academic Year:\*\* 2026–2027  

\*\*Semester:\*\* I  

\*\*Group:\*\* A  



\---



\## 1. Introduction



Phase VI focuses on advanced PL/SQL programming, database auditing, security, and performance analysis in the Hotel Management System.



The objective is to enforce database operation restrictions, record database activities, protect sensitive operations, and analyze SQL performance using Oracle SQL Trace and TKPROF.



\## 2. Technologies Used



\- Oracle Database 21c XE

\- PL/SQL

\- SQL\*Plus

\- Oracle SQL Trace

\- TKPROF

\- Windows CMD

\- Git and GitHub



\## 3. Phase VI Implementation



\### 3.1 Holiday Management



A HOLIDAYS table stores public holiday information, including:

\- Holiday date

\- Holiday name

\- Description



\### 3.2 Database Auditing



An AUDIT\_LOG table records database activities.



The audit records include:

\- Database username

\- Action date and time

\- Table name

\- Operation performed

\- Result (ALLOWED or DENIED)

\- Additional details



An autonomous transaction procedure ensures that denied operations can still be recorded even when the original database operation fails.



\### 3.3 PL/SQL Function



The function `FN\_IS\_RESTRICTED\_DAY` checks whether a given date is restricted according to the implemented weekday and holiday rules.



\### 3.4 Database Triggers



The project uses:

\- A compound trigger on the BOOKING table.

\- Simple triggers on the other protected business tables.



The triggers enforce restrictions and record allowed or denied operations.



\### 3.5 Database Security



The project includes:

\- A HOTEL\_EMPLOYEE database user.

\- Restricted privileges on the BOOKING table.

\- A parameterized dynamic SQL procedure named `PR\_SAFE\_BOOKING\_SEARCH`.



Bind variables are used to prevent user input from being interpreted as executable SQL.



\### 3.6 SQL Performance Analysis



Oracle SQL Trace was enabled to capture two transactions:



1\. Individual booking lookup using BOOKING\_ID.

2\. Hotel booking summary using GROUP BY, COUNT, and AVG.



The generated trace file was formatted using TKPROF.



The analysis compares:

\- Parse, execute, and fetch calls.

\- CPU time.

\- Elapsed time.

\- Physical disk reads.

\- Consistent reads.

\- Execution plans.



The individual booking lookup used an index unique scan, while the hotel summary used a full table scan.



\## 4. Project Folder Structure



```text

Phase 6/

│

├── README.md

│

├── plsql/

│   ├── triggers/

│   └── security/

│

├── queries/

│   └── 01\_trace\_performance\_queries.sql

│

├── trace/

│   └── phase6\_trace\_analysis.prf

│

├── docs/

│   └── phase6\_performance\_analysis.md

│

└── screenshots/

```



\## 5. Testing and Validation



Testing was performed to verify:

\- Restricted database operations.

\- Allowed and denied audit records.

\- Trigger execution.

\- Employee database permissions.

\- SQL injection protection.

\- SQL performance using TKPROF.



\## 6. Conclusion



Phase VI demonstrates the use of advanced PL/SQL programming to improve database security, enforce business rules, maintain audit records, and monitor SQL performance.



The implementation combines database triggers, stored procedures, functions, autonomous transactions, access control, and performance analysis to improve the reliability and management of the Hotel Management System.

