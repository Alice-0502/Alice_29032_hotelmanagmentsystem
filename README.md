# Hotel Management System

## 1. Project Information

**Project Title:** Hotel Management System

**Student Name:** UMUTONI HIGIRO Alice

**Student ID:** 29032

**Course:** INSY 8311 – Database Development with PL/SQL

**Instructor:** Eric Maniraguha

**Academic Year:** 2026–2027, Semester I

---

## 2. Problem Statement

Many hotels face challenges managing reservations for conference halls, wedding venues, banquet halls, restaurant tables, spa services and other facilities due to manual processes and disconnected management systems. These challenges can result in booking conflicts, poor resource utilization, difficulties tracking payments and inefficient management of customer information.

This project proposes an Oracle-based Hotel Management System that centralizes facility and service reservations, customer information, payment tracking and availability management to improve operational efficiency and customer satisfaction.

---

## 3. Project Objectives

### Main Objective

To develop an Oracle-based Hotel Management System that centralizes hotel facility reservations, customer information, payment tracking and availability management to improve operational efficiency and customer satisfaction.

### Specific Objectives

- To design and develop a centralized database for managing hotel customers, facilities, reservations and payments.
- To implement reservation and availability management functionalities that prevent double bookings.
- To develop PL/SQL procedures, functions, triggers and packages for automating hotel reservation and payment operations.
- To generate reports that help hotel administrators monitor reservations, payments and facility utilization.
- To develop an interactive user interface for managing hotel operations efficiently.

---

## 4. Data Source

**Dataset Name:** Hotel Booking Demand Dataset  
**Source:** Kaggle  
**Link:** [Hotel Booking Demand Dataset](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand)

The dataset contains hotel booking information, including arrival dates, booking status, cancellations, hotel types, meal preferences and other reservation-related information.

The dataset will support database development, testing and analysis of general hotel booking patterns. Since it mainly focuses on hotel room bookings, additional sample records relevant to facility and service reservations will be needed to test the specific functions of this project.

---

## 5. Proposed Innovation

The project will implement an interactive user interface using **Oracle APEX** connected to the Oracle database.

The application will allow hotel staff to:

- Register and manage customers.
- View available facilities and services.
- Create and manage reservations.
- Check facility availability.
- Record and track payments.
- View reservation and payment reports.

The system will use PL/SQL business rules to prevent double bookings and ensure accurate reservation and payment management.

---

## 6. Planned Database Tables

The following tables are planned for the system:

| Table Name | Description |
|---|---|
| CUSTOMER | Stores customer information. |
| EMPLOYEE | Stores hotel employee information. |
| FACILITY | Stores hotel facilities such as conference halls, wedding venues and banquet halls. |
| SERVICE | Stores additional hotel services such as spa and restaurant services. |
| RESERVATION | Stores customer reservation information. |
| RESERVATION_DETAIL | Stores the facilities or services associated with each reservation. |
| PAYMENT | Stores customer payment information. |

---

## 7. Planned PL/SQL Features

| PL/SQL Feature | Purpose |
|---|---|
| Procedures | Register customers, create reservations and record payments. |
| Functions | Calculate reservation costs, payments and outstanding balances. |
| Cursors | Retrieve reservation and payment information for reports. |
| Packages | Organize related customer, reservation and payment procedures. |
| Triggers | Prevent double bookings and automatically enforce database rules. |
| Exceptions | Handle errors such as unavailable facilities, invalid payments and incorrect reservation information. |

---

## 8. Phase I – Business Process Modeling

### Selected Business Process

**Hotel Facility and Service Reservation Process**

This process describes how customers request hotel facilities or services, how the hotel checks availability, creates reservations, processes payments and confirms reservations.

### Actors Involved

1. **Customer:** Requests a reservation, provides information and makes payment.
2. **Reservation Officer:** Receives reservation requests and enters customer details.
3. **Hotel Management System:** Checks availability, creates reservation records and updates reservation information.
4. **Cashier:** Receives, verifies and records customer payments.

### Business Process Modeling Tool

**Tool Used:** diagrams.net (draw.io)

### BPMN Diagram

View the BPMN from the link below.

**Published Diagram Link:** [View Published Diagram](https://drive.google.com/file/d/1YokJHN9Q-e1mwSsW_Zb57crzFJY5g790/view?usp=drive_link)

### Business Process Explanation

The explanation of the Hotel Facility and Service Reservation BPMN diagram is provided in the Phase 1 folder under the name `BUSINESS PROCESS EXPLANATION.pdf`.

---

## 9. Phase II – Data Sourcing and Normalization

### Phase Overview

Phase II focuses on collecting, understanding and preparing the dataset for database design. It involves identifying relevant entities, examining the original dataset, applying normalization principles, mapping source fields to database tables and preparing the database design documentation.

### Dataset Used

**Dataset Name:** Hotel Booking Demand Dataset  
**File Name:** `hotel_bookings.csv`  
**Source:** Kaggle

The original CSV dataset is stored in the project's raw data folder.

The dataset contains hotel booking records and fields such as hotel type, arrival dates, number of guests, meal preferences, market segment, room types, booking status and payment-related information.

**Note:** The Kaggle dataset mainly represents hotel room bookings. The final Hotel Management System focuses on facility and service reservations. Therefore, the dataset will be used for database design and general booking analysis, while additional sample records may be required to represent the project's specific facilities and services.

### Phase II Activities

1. **Data Collection:** Obtain and store the original Hotel Booking Demand dataset without modifying the raw file.
2. **Dataset Description:** Prepare a dataset card describing the dataset, its source, structure and limitations.
3. **Entity Identification:** Identify the main entities represented in the dataset.
4. **Data Normalization:** Examine the data through Unnormalized Form (UNF), First Normal Form (1NF), Second Normal Form (2NF) and Third Normal Form (3NF).
5. **Field Mapping:** Map the original dataset fields to the proposed database tables or explain why particular fields are excluded.
6. **Entity Relationship Diagram:** Develop a logical ERD showing entities, attributes and relationships.
7. **Data Dictionary:** Document the database tables, attributes, data types, keys and constraints.

### Phase II Deliverables

| Deliverable | Description |
|---|---|
| Raw Dataset | Original `hotel_bookings.csv` file. |
| Dataset Card | Description, source, structure and limitations of the dataset. |
| Normalization Document | UNF, 1NF, 2NF and 3NF analysis. |
| Field Mapping | Mapping of original dataset fields to target database tables. |
| ERD | Logical Entity Relationship Diagram. |
| Data Dictionary | Description of tables, columns, data types and keys. |

### Phase II Folder

The Phase II work is organized inside the `Phase 2` folder.

---

## 10. Phase III – Database (PDB) Creation

### 10.1 Phase Description

This phase focuses on creating and configuring an Oracle Pluggable Database (PDB) for the Hotel Management System. It establishes the database environment required to store and manage the system's data.

### 10.2 Database Configuration

The following database components were configured:

- **CDB Name:** XE
- **PDB Name:** A_29032_ALICE_HOTEL_DB
- **Administrator Username:** ALICE_ADMIN
- **Database Version:** Oracle Database 21c Express Edition
- **Archive Mode:** ARCHIVELOG

The project PDB was successfully created, opened in READ WRITE mode and configured to automatically open when the database restarts.

### 10.3 Administrator User Configuration

An administrator account named `ALICE_ADMIN` was configured inside the project PDB.

The following configurations were completed:

- Granted the DBA role.
- Set and unlocked the administrator account.
- Verified the account status.
- Confirmed the administrator's database privileges.

### 10.4 Tablespace Creation

Three tablespaces were created to organize database storage.

| Tablespace | Initial Size | Autoextend | Maximum Size | Purpose |
|---|---:|---|---:|---|
| HOTEL_DATA | 100 MB | Yes, 10 MB | 1 GB | Stores database tables |
| HOTEL_IDX | 50 MB | Yes, 10 MB | 500 MB | Stores database indexes |
| HOTEL_TEMP | 50 MB | Yes, 10 MB | 500 MB | Temporary database operations |

The administrator account was assigned:

- `HOTEL_DATA` as its default tablespace.
- `HOTEL_TEMP` as its temporary tablespace.
- Unlimited quota on `HOTEL_DATA` and `HOTEL_IDX`.

### 10.5 Archive Logging Configuration

ARCHIVELOG mode was enabled for the Oracle XE container database.

The configuration involved:

1. Checking the current archive logging mode.
2. Shutting down the database.
3. Restarting the database in MOUNT mode.
4. Enabling ARCHIVELOG mode.
5. Opening the database.
6. Verifying that archive logging was enabled.

**Note:** ARCHIVELOG is configured at the Container Database (CDB) level, not independently for an individual Pluggable Database (PDB). Therefore, enabling it affects the entire CDB and its PDBs.

### 10.6 Enterprise Manager Express Configuration

Enterprise Manager Express was configured using HTTPS port `5532`, based on the last two digits of the student ID.

**Access URL:** https://localhost:5532/em

Successful access to the Enterprise Manager dashboard confirmed that the management interface was working.

### 10.7 Phase III SQL Scripts

The `database/setup/` folder contains the following SQL scripts:

| Script | Description |
|---|---|
| `01_create_pdb.sql` | Creates and opens the project PDB. |
| `02_create_user.sql` | Configures the PDB administrator account. |
| `03_tablespaces.sql` | Creates and configures the three tablespaces. |
| `04_archive_log.sql` | Enables and verifies ARCHIVELOG mode. |
| `05_verify.sql` | Verifies the database configuration. |

### 10.8 Screenshots and Evidence

The `screenshots/` folder contains evidence of the completed database configuration, including:

- PDB creation.
- PDB opening and status.
- Administrator account configuration.
- Administrator connection.
- Tablespace creation and verification.
- ARCHIVELOG configuration.
- Enterprise Manager Express dashboard.

### 10.9 Phase III Conclusion

Phase III successfully established the Oracle database environment for the Hotel Management System. The project PDB was created and configured, the administrator account was granted the required privileges, three tablespaces were established, and ARCHIVELOG mode was enabled. Enterprise Manager Express was also configured and accessed successfully.

---

## 11. Project Folder Structure

The project is organized into folders according to the different project phases.

```text
Hotel-Management-System/
│
├── README.md
│
├── Phase_1/
│   ├── Hotel Facility and Service Reservation.drawio.pdf
│   └── BUSINESS PROCESS EXPLANATION.pdf
│
├── Phase 2/
│   ├── data/
│   │   ├── raw/
│   │   │   └── hotel_bookings.csv
│   │   └── dataset_card.md
│   │
│   └── docs/
│       └── design/
│           ├── normalization.md
│           ├── field_mapping.md
│           ├── erd.png
│           ├── hotel_management_erd.drawio
│           └── data_dictionary.md
│
├── Phase 3/
│   ├── README.md
│   │
│   ├── database/
│   │   └── setup/
│   │       ├── 01_create_pdb.sql
│   │       ├── 02_create_user.sql
│   │       ├── 03_tablespaces.sql
│   │       ├── 04_archive_log.sql
│   │       └── 05_verify.sql
│   │
│   └── screenshots/
│       ├── 01_default_file_location.png
│       ├── 02_pdb_created.png
│       ├── 03_pdb_opened.png
│       ├── 04_admin_user_created.png
│       ├── 05_admin_connection.png
│       ├── 06_tablespaces_verification.png
│       ├── 07_archive_log_enabled.png
│       └── 08_enterprise_manager.png
│
└── [Future project phases]
```

Additional folders and files will be added as the project progresses.

---

---

## 12. Phase IV – Database Implementation and Data Loading

### 12.1 Phase Description

Phase IV focuses on implementing the physical database structure in Oracle Database. It involves creating tables, defining relationships, applying constraints, loading cleaned data, creating indexes and views, and testing database integrity.

### 12.2 Database Implementation

The following activities were completed:

- Created the required database tables using SQL DDL statements.
- Defined primary keys and foreign key relationships.
- Applied NOT NULL, UNIQUE and CHECK constraints.
- Created indexes to improve query performance.
- Developed views to simplify data retrieval and reporting.
- Implemented referential integrity rules.

### 12.3 Data Cleaning and Loading

The Hotel Booking Demand dataset was cleaned and prepared before loading into the Oracle database.

- Original dataset records: 119,390.
- Final cleaned booking records: 87,396.
- Created staging structures for data preparation.
- Loaded data into the normalized database tables.
- Created lookup and reference records for hotels, countries, meals, room types, market segments, distribution channels, agents and companies.

### 12.4 Database Objects

The phase included:

- Database tables and relationships.
- Primary key and foreign key constraints.
- CHECK, NOT NULL and UNIQUE constraints.
- Database indexes.
- Views, including `VW_BOOKING_DETAILS`.
- Data validation and integrity queries.

### 12.5 Testing and Validation

Testing was performed to verify:

- Successful insertion and retrieval of records.
- Rejection of invalid data.
- Enforcement of database constraints.
- Referential integrity.
- Foreign key deletion behaviors, including CASCADE, SET NULL and NO ACTION.
- Correct operation of database views and indexes.

### 12.6 Phase IV Conclusion

Phase IV successfully implemented the physical database structure and loaded the cleaned dataset. The final BOOKING table contained 87,396 records, and database constraints, indexes and views were created and tested.

---

## 13. Phase V – PL/SQL Programming and Analytics

### 13.1 Phase Description

Phase V focuses on developing PL/SQL program units to automate database operations, enforce business rules and generate useful analytical information.

### 13.2 Stored Procedures

The following procedures were implemented:

| Procedure | Description |
|---|---|
| `PR_CANCEL_BOOKING` | Cancels an existing booking. |
| `PR_UPDATE_BOOKING_ADR` | Updates the Average Daily Rate (ADR) of a booking. |
| `PR_ADD_SPECIAL_REQUEST` | Adds a special request to a booking. |

### 13.3 Functions

The following functions were developed:

| Function | Description |
|---|---|
| `FN_TOTAL_STAY_NIGHTS` | Calculates the total number of stay nights. |
| `FN_BOOKING_TOTAL_AMOUNT` | Calculates the total booking amount. |
| `FN_HOTEL_BOOKING_COUNT` | Returns the number of bookings associated with a hotel. |
| `FN_BOOKING_EXISTS` | Checks whether a booking exists. |

### 13.4 PL/SQL Package

A package named `PKG_BOOKING_MANAGEMENT` was developed to organize related booking management operations.

It includes the procedure:

- `PR_SHOW_HOTEL_BOOKING_SAMPLE` – Displays sample booking information for a selected hotel.

### 13.5 Analytical Queries

Analytical SQL scripts were developed to examine booking information, including:

- ADR ranking.
- Cumulative booking analysis.
- Average ADR analysis.
- Customer type analysis.

### 13.6 Testing and Validation

The following test scripts were created:

1. `01_procedure_tests.sql`
2. `02_invalid_input_tests.sql`
3. `03_function_tests.sql`
4. `04_invalid_function_tests.sql`
5. `05_package_tests.sql`

Testing covered successful operations, invalid inputs, missing records, calculations and exception handling.

### 13.7 Phase V Conclusion

Phase V successfully implemented and tested PL/SQL procedures, functions, a package and analytical queries. These database program units support automated booking operations, calculations and reporting.

---

## 14. Phase VI – Database Security, Triggers, Auditing and Performance

### 14.1 Phase Description

Phase VI focuses on improving database security, enforcing additional business rules through triggers, maintaining audit records and analyzing SQL performance.

### 14.2 Trigger Implementation

Triggers were implemented to enforce database rules and monitor changes.

The implementation includes:

- Simple database triggers.
- A compound trigger on the BOOKING table.
- Holiday and restricted-day validation.
- Automatic auditing of selected database operations.
- Protection against unauthorized database modifications.

A total of 19 triggers were enabled.

### 14.3 Holiday Management

A HOLIDAYS table was implemented to store restricted dates.

A PL/SQL function named `FN_IS_RESTRICTED_DAY` was created to check restricted days and support reservation-related business rules.

### 14.4 Database Auditing

An audit logging mechanism was implemented to record database activities.

The audit functionality captures information such as:

- Database user.
- Table name.
- Operation performed.
- Operation result.
- Additional operation details.

Both permitted and denied operations were considered in the auditing implementation.

### 14.5 Database Security

Security measures included:

- Creating and configuring database privileges.
- Restricting access to protected tables.
- Granting limited permissions to the HOTEL_EMPLOYEE user.
- Protecting sensitive database operations.
- Implementing SQL injection protection using bind variables.

### 14.6 SQL Injection Protection

A protected PL/SQL procedure was implemented to retrieve booking information safely.

Testing demonstrated that a valid booking identifier could retrieve the expected record, while malicious input was rejected.

### 14.7 Performance Analysis

Oracle SQL Trace and TKPROF were used to analyze database query performance.

The analysis included:

- Individual booking lookup.
- Hotel booking aggregation.
- Execution plans.
- Logical and physical reads.
- Query execution time.

The results were documented in the Phase VI performance analysis report.

### 14.8 Phase VI Deliverables

The Phase VI folder contains:

- Trigger implementation scripts.
- Holiday restriction logic.
- SQL injection protection script.
- Performance analysis queries.
- SQL Trace output.
- Performance analysis documentation.
- Phase VI report PDF.
- Screenshots showing implementation and testing evidence.

### 14.9 Phase VI Conclusion

Phase VI successfully strengthened the database through triggers, auditing, security controls and SQL injection protection. SQL Trace and TKPROF were also used to evaluate query performance and document the results.

---

## 15. Phase VII – Innovation, Documentation and Project Presentation

### 15.1 Phase Description

Phase VII focuses on presenting the completed database project, documenting its innovation component, explaining the data pipeline and preparing the final project presentation.

### 15.2 Oracle APEX Installation

Oracle Application Express (APEX) version 26.2.0 was installed in the project Oracle database environment.

Installation was verified successfully, and the APEX schema was confirmed as VALID.

**Environment:**

| Component | Configuration |
|---|---|
| Database | Oracle Database 21c XE |
| PDB | A_29032_ALICE_HOTEL_DB |
| Database Schema | ALICE_ADMIN |
| Oracle APEX | Version 26.2.0 |

**Implementation Status:** APEX installation was completed successfully. Oracle REST Data Services (ORDS) configuration and deployment of the browser-based application remain future work.

### 15.3 Proposed Application Features

The planned APEX application is intended to support:

- Customer management.
- Facility and service management.
- Reservation management.
- Availability checking.
- Payment tracking.
- Administrative reporting.

The application will use the existing Oracle database and PL/SQL business logic.

### 15.4 Data Pipeline Documentation

The data pipeline document explains the movement of data through the project:

1. Collection of the original Hotel Booking Demand dataset.
2. Data cleaning and preparation.
3. Database design and normalization.
4. Oracle database and PDB configuration.
5. Creation of database tables and loading of records.
6. Implementation of PL/SQL procedures, functions and packages.
7. Application of triggers, security and auditing.
8. Data analysis and reporting.
9. Planned integration with Oracle APEX.

### 15.5 Project Presentation

A PowerPoint presentation was prepared to explain the complete project.

It covers:

- Project introduction and problem statement.
- Proposed solution and objectives.
- Database design and data preparation.
- Database implementation.
- PL/SQL programming.
- Triggers, security and auditing.
- Performance analysis.
- Innovation and Oracle APEX.
- Project results and future improvements.

### 15.6 Phase VII Deliverables

The Phase VII folder contains:

| File or Folder | Description |
|---|---|
| `README.md` | Phase VII overview and implementation status. |
| `innovation/README.md` | Oracle APEX installation and innovation documentation. |
| `docs/data_pipeline.md` | Documentation of the project's data pipeline. |
| `presentation/GroupA_29032_Alice_HotelManagementSystem_presentation.pptx` | Final project presentation. |

### 15.7 Future Improvements

Future development may include:

- Configuring Oracle REST Data Services (ORDS).
- Developing and deploying the complete Oracle APEX application.
- Creating interactive dashboards.
- Adding more facility and service reservation sample records.
- Expanding administrative reporting and system functionality.

### 15.8 Phase VII Conclusion

Phase VII completed the project documentation, data pipeline explanation and final presentation. Oracle APEX 26.2.0 was installed and verified successfully. ORDS configuration and deployment of the complete browser-based application remain future improvements.

---

## 16. Overall Project Conclusion

The Hotel Management System project demonstrates the development of an Oracle-based database environment through business process modeling, data sourcing, normalization, database configuration, physical database implementation, PL/SQL programming, security, auditing and performance analysis.

The project established an Oracle database environment, loaded and analyzed 87,396 cleaned booking records, implemented database constraints and program units, and introduced security and auditing mechanisms.

The project also explored Oracle APEX as the innovation component, with its installation completed successfully.

Overall, the project demonstrates the application of database development concepts and Oracle PL/SQL techniques to hotel management operations.

---

## 17. References

1. Kaggle. (n.d.). *Hotel Booking Demand Dataset*. [https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand)

2. Oracle. (n.d.). *Oracle Database Documentation*. [https://docs.oracle.com/en/database/oracle/oracle-database/](https://docs.oracle.com/en/database/oracle/oracle-database/)

3. Oracle. (n.d.). *Oracle Hospitality Solutions*. [https://www.oracle.com/hospitality/](https://www.oracle.com/hospitality/)

---


