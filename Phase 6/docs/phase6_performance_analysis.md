\# SQL Trace and TKPROF Performance Analysis



\## 1. Introduction



SQL Trace was enabled to monitor two SQL transactions in the Hotel Management System. The generated trace file was processed using TKPROF to analyze database performance.



\## 2. Transaction 1: Individual Booking Lookup



SQL statement:



```sql

SELECT BOOKING\_ID, HOTEL\_ID, ADR

FROM ALICE\_ADMIN.BOOKING

WHERE BOOKING\_ID = 63832;

```



Results:

\- Parse calls: 1

\- Execute calls: 1

\- Fetch calls: 2

\- Rows returned: 1

\- CPU time: 0.00 seconds

\- Elapsed time: 0.00 seconds

\- Physical disk reads: 0

\- Consistent reads: 3



Oracle used an INDEX UNIQUE SCAN on the PK\_BOOKING primary key index. This allowed the database to locate the requested booking efficiently.



\## 3. Transaction 2: Hotel Booking Summary



SQL statement:



```sql

SELECT HOTEL\_ID,

&#x20;      COUNT(\*) AS TOTAL\_BOOKINGS,

&#x20;      ROUND(AVG(ADR), 2) AS AVERAGE\_ADR

FROM ALICE\_ADMIN.BOOKING

GROUP BY HOTEL\_ID

ORDER BY HOTEL\_ID;

```



Results:

\- Parse calls: 1

\- Execute calls: 1

\- Fetch calls: 2

\- Rows returned: 2

\- CPU time: 0.00 seconds

\- Elapsed time: 0.24 seconds

\- Physical disk reads: 1,617

\- Consistent reads: 1,619

\- Records processed: 87,396



Oracle used a FULL TABLE SCAN to examine the BOOKING table and calculate the aggregate results.



\## 4. Performance Comparison



The individual booking lookup was more efficient because it used the primary key index to retrieve one specific record.



The hotel summary query required more database resources because it processed all 87,396 booking records. It took 0.24 seconds and performed 1,617 physical disk reads.



The full table scan was appropriate for this aggregation because the database needed to examine the booking records to calculate the totals and average ADR for each hotel.



\## 5. Recommendations



1\. Continue using primary key indexes for individual record lookups.

2\. Review frequently executed queries and their execution plans.

3\. Consider suitable indexes for frequently used filtering and grouping operations after evaluating their benefits.

4\. Monitor database performance as the number of booking records increases.



\## 6. Conclusion



The TKPROF analysis demonstrated how Oracle uses different execution methods depending on the SQL operation. The primary key index supported efficient individual booking retrieval, while the full table scan supported the hotel booking summary.



SQL Trace and TKPROF provided useful information about execution time, disk reads, consistent reads, and execution plans.

