HOTEL MANAGEMENT SYSTEM – DATA PIPELINE



\## 1. Overview



The data pipeline describes how source data moves through the project, from initial collection and preparation to database implementation, business logic and final reporting.



\## 2. Pipeline Stages



\### Stage 1: Data Source

\- Source: Hotel Booking Demand dataset.

\- Original dataset: 119,390 records.

\- Format: CSV.

\- Location: `Phase 2/data/raw/hotel\_bookings.csv`.



\### Stage 2: Data Preparation

\- Examined the source dataset.

\- Cleaned and validated records.

\- Handled missing and inconsistent values.

\- Prepared data for relational database loading.



\### Stage 3: Database Design

\- Applied normalization principles.

\- Designed the Entity Relationship Diagram (ERD).

\- Defined primary keys and foreign keys.

\- Prepared the data dictionary.



\### Stage 4: Database Infrastructure

\- Created the Oracle 21c XE Pluggable Database.

\- Configured the project administrator.

\- Created database tablespaces.

\- Enabled ARCHIVELOG mode.



\### Stage 5: Data Loading

\- Created database tables and constraints.

\- Loaded cleaned records into the database.

\- Created indexes and views.

\- Final booking records: 87,396.



\### Stage 6: PL/SQL Processing

\- Developed stored procedures and functions.

\- Created a booking management package.

\- Implemented analytical SQL queries.

\- Tested valid and invalid operations.



\### Stage 7: Security and Auditing

\- Implemented database triggers.

\- Enforced restricted-day and holiday rules.

\- Implemented audit logging.

\- Configured employee privileges.

\- Added SQL injection protection.



\### Stage 8: Innovation and Reporting

\- Installed Oracle APEX 26.2.0.

\- Verified the APEX installation in the project PDB.

\- Prepared the platform for future web application development.

\- Used SQL Trace and TKPROF for performance analysis.



\## 3. Pipeline Flow



```text

HOTEL BOOKING DEMAND DATASET

&#x20;            |

&#x20;            v

&#x20;      DATA CLEANING

&#x20;            |

&#x20;            v

&#x20;  NORMALIZATION AND ERD

&#x20;            |

&#x20;            v

&#x20;    ORACLE 21c PDB

&#x20;            |

&#x20;            v

&#x20; TABLES AND DATA LOADING

&#x20;            |

&#x20;            v

&#x20;    PL/SQL PROCESSING

&#x20;            |

&#x20;            v

&#x20;SECURITY, TRIGGERS AND AUDIT

&#x20;            |

&#x20;            v

&#x20; ANALYTICS AND REPORTING

&#x20;            |

&#x20;            v

&#x20;     FINAL RESULTS

&#x20;            |

&#x20;            v

&#x20;      ORACLE APEX

&#x20;   (Future application)

```



\## 4. Challenges



\- Handling missing values in the original dataset.

\- Maintaining data consistency during loading.

\- Designing appropriate relationships and constraints.

\- Implementing complex database restrictions.

\- Testing database security and auditing.



\## 5. Future Improvements



\- Complete ORDS configuration and APEX application development.

\- Introduce interactive dashboards.

\- Improve reporting and visualization.

\- Integrate payment services and automated notifications.



\## 6. Conclusion



The pipeline demonstrates the complete movement of data from its original source through preparation, database implementation, PL/SQL processing, security and reporting.

