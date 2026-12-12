\# INNOVATION: ORACLE APEX



\## 1. Overview



The selected innovation for the Hotel Management System is Oracle Application Express (APEX), a low-code development platform for creating browser-based database applications.



APEX provides a graphical interface that can simplify database interaction and support hotel management activities.



\## 2. Technology Used



\- \*\*Tool:\*\* Oracle Application Express (APEX)

\- \*\*Version:\*\* 26.2.0

\- \*\*Database:\*\* Oracle Database 21c Express Edition

\- \*\*PDB:\*\* A\_29032\_ALICE\_HOTEL\_DB

\- \*\*Database Schema:\*\* ALICE\_ADMIN

\- \*\*Web connectivity technology:\*\* Oracle REST Data Services (ORDS)



\## 3. Database Connection



APEX was installed in the project PDB.



The application is intended to use the existing Oracle database schema and its tables, views, procedures and functions.



Database connection credentials must be configured securely and must not be published in the GitHub repository.



\## 4. Innovation Objectives



The proposed APEX application aims to:



\- Provide a user-friendly interface for hotel management.

\- Display hotel facility and service information.

\- Support customer and payment management.

\- Present database reports and analytical information.

\- Simplify access to database operations.



\## 5. Business Rule Enforcement



The database remains responsible for enforcing business rules.



Existing PL/SQL procedures, functions and triggers provide:



\- Restricted-day operation control.

\- Holiday restrictions.

\- Audit logging.

\- Employee access control.

\- SQL injection protection.



Any future APEX application must use the database controls rather than bypassing them.



\## 6. Installation and Deployment Status



Oracle APEX 26.2.0 was successfully installed and verified in the project PDB.



The installation status was confirmed as VALID in DBA\_REGISTRY.



ORDS configuration and the development of the actual APEX application are pending.



Therefore, the APEX installation is complete, but the browser-based application is not yet deployed.



\## 7. Future Development



The next development steps are:



1\. Install and configure ORDS.

2\. Access the APEX development environment through a browser.

3\. Create the Hotel Management System application.

4\. Connect application pages to the project database.

5\. Test application operations against existing database restrictions.



\## 8. Conclusion



Oracle APEX was selected as the innovation platform to provide a foundation for a future web-based Hotel Management System.



The completed installation establishes the platform within the project database environment.



