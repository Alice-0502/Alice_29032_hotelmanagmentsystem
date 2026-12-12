\# PHASE VII: DOCUMENTATION, INNOVATION AND FINAL PRESENTATION



\## Project Information



\- \*\*Project:\*\* Hotel Management System

\- \*\*Student:\*\* UMUTONI HIGIRO Alice

\- \*\*Student ID:\*\* 29032

\- \*\*Course:\*\* INSY 8311 – Database Development with PL/SQL

\- \*\*Instructor:\*\* Eric Maniraguha

\- \*\*Academic Year:\*\* 2026–2027

\- \*\*Semester:\*\* I

\- \*\*Group:\*\* Monday Group A

\- \*\*Database:\*\* Oracle 21c XE

\- \*\*PDB:\*\* A\_29032\_ALICE\_HOTEL\_DB



\## 1. Introduction



This phase presents the final documentation, innovation work and presentation materials for the Hotel Management System project.



The system manages hotel facilities and services, including conference halls, wedding venues, banquet halls, restaurant tables and spa services. It also supports customer information, payments, availability management and reporting.



Room reservations are outside the scope of this project.



\## 2. Project Development Summary



The project was completed through the following phases:



\- \*\*Phase 1:\*\* Business process analysis and documentation.

\- \*\*Phase 2:\*\* Dataset preparation, normalization, ERD and data dictionary.

\- \*\*Phase 3:\*\* Oracle PDB, user and tablespace configuration.

\- \*\*Phase 4:\*\* Database tables, constraints, indexes, views and data loading.

\- \*\*Phase 5:\*\* PL/SQL procedures, functions, packages and analytical queries.

\- \*\*Phase 6:\*\* Business-rule enforcement, triggers, auditing, security and performance analysis.

\- \*\*Phase 7:\*\* Final documentation, innovation and presentation.



\## 3. Innovation



Oracle Application Express (APEX) 26.2.0 was installed in the project PDB as the selected web-based innovation platform.



APEX provides a browser-based environment for developing database applications. Oracle REST Data Services (ORDS) is required to make the APEX environment accessible through a browser.



The APEX installation was completed. ORDS configuration and application development remain separate deployment tasks.



The database's PL/SQL business rules remain responsible for enforcing restrictions and protecting data.



\## 4. Database Security and Reliability



The project includes:



\- Database triggers enforcing restricted-day business rules.

\- Holiday management.

\- Audit logging of database operations.

\- Employee access restrictions.

\- SQL injection protection using bind variables.

\- Validation and transaction testing.



\## 5. Performance Analysis



SQL Trace and TKPROF were used to examine database query performance. The analysis covered an individual booking lookup and a hotel-level aggregate query.



The performance findings are documented in:



`Phase 6/docs/phase6\_performance\_analysis.md`



\## 6. Project Challenges



The main challenges included:



\- Cleaning and validating a large hotel booking dataset.

\- Managing missing and inconsistent source data.

\- Designing relationships and enforcing referential integrity.

\- Implementing complex PL/SQL business rules.

\- Testing triggers, permissions and audit logging.

\- Configuring the web-based innovation environment.



\## 7. Future Improvements



Future improvements may include:



\- Completing the APEX web application deployment.

\- Adding interactive management dashboards.

\- Improving reporting and visualization.

\- Introducing additional user roles.

\- Adding automated notifications and payment integration.



\## 8. Conclusion



The project demonstrates the development of an Oracle-based Hotel Management System using relational database design, data processing, PL/SQL programming, security controls, auditing and performance analysis.



The completed phases provide the database foundation for managing hotel facilities and services reliably.



\## 9. Project Repository



GitHub: https://github.com/Alice-0502/Alice\_29032\_hotelmanagmentsystem



