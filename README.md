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

## 12. References

1. Kaggle. (n.d.). *Hotel Booking Demand Dataset*. [https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand)

2. Oracle. (n.d.). *Oracle Database Documentation*. [https://docs.oracle.com/en/database/oracle/oracle-database/](https://docs.oracle.com/en/database/oracle/oracle-database/)

3. Oracle. (n.d.). *Oracle Hospitality Solutions*. [https://www.oracle.com/hospitality/](https://www.oracle.com/hospitality/)

Additional research papers, reports and technical sources will be added as the project research progresses.
