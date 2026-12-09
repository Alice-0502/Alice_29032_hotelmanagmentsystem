# PHASE IV – TABLES, DATA LOADING AND VALIDATION

## 1. Project Information

**Project Title:** Hotel Management System
**Student Name:** UMUTONI HIGIRO Alice
**Student ID:** 29032
**Course:** INSY 8311 – Database Development with PL/SQL
**Instructor:** Eric Maniraguha
**Academic Year:** 2026–2027, Semester I

## 2. Introduction

Phase IV focuses on creating database tables, implementing constraints, loading data, creating indexes and views, and validating the database.

The project uses the Kaggle Hotel Booking Demand dataset to implement and test a relational database using Oracle Database 21c XE.

## 3. Dataset and Data Loading

**Dataset:** Hotel Booking Demand
**Source:** [Kaggle – Hotel Booking Demand](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand)

The original dataset contains 119,390 records and 32 columns.

The dataset was imported into the `HOTEL_BOOKINGS_STAGING` table using SQL\*Loader. All staging columns were initially stored as text.

### Data Cleaning

The following cleaning operations were performed:

- Removed unnecessary spaces using TRIM.
- Removed 31,994 duplicate records.
- Converted literal `NULL` values in agent and company columns into SQL NULL.
- Converted four `NA` values in the children column into SQL NULL.
- Replaced 452 missing country values with `UNK`.
- Checked important fields for missing values.

After cleaning, the staging table contained **87,396 records**.

## 4. Database Tables

The database contains ten tables:

1. HOTEL
2. COUNTRY
3. MEAL
4. ROOM_TYPE
5. MARKET_SEGMENT
6. DISTRIBUTION_CHANNEL
7. AGENT
8. COMPANY
9. BOOKING
10. BOOKING_SPECIAL_REQUEST

The tables were designed using relational database principles and normalized to Third Normal Form (3NF).

The `BOOKING_SPECIAL_REQUEST` table extends the dataset by allowing individual special-request descriptions to be stored separately.

## 5. Constraints and Relationships

The following constraints were implemented:

- Primary Key (PK)
- Foreign Key (FK)
- NOT NULL
- UNIQUE
- CHECK

Foreign key delete rules were also implemented and tested:

- **ON DELETE CASCADE:** Deletes related special-request records when a booking is deleted.
- **ON DELETE SET NULL:** Sets the agent reference to NULL when an agent is deleted.
- **NO ACTION:** Prevents deletion of a hotel that still has related bookings.

All table constraints were verified as ENABLED and VALIDATED.

## 6. Indexes

Twelve indexes were created in the `HOTEL_IDX` tablespace.

They include:

- Indexes on all foreign key columns.
- A composite index on booking arrival date columns.
- A unique function-based index on `UPPER(country_code)`.

These indexes improve query performance and support efficient data retrieval.

## 7. Views

Three views were created:

1. `VW_BOOKING_DETAILS` – combines booking information with related hotel and lookup information.
2. `VW_BOOKING_SUMMARY` – provides grouped booking statistics for each hotel.
3. `VW_ACTIVE_BOOKINGS` – displays confirmed bookings and is protected using WITH READ ONLY.

All three views were successfully queried.

## 8. Data Validation Results

The following validation checks were performed:

| Validation                        |  Result |
| --------------------------------- | ------: |
| Original dataset records          | 119,390 |
| Duplicate records removed         |  31,994 |
| Cleaned staging records           |  87,396 |
| Final BOOKING records             |  87,396 |
| Orphan foreign key records        |       0 |
| Table constraints                 |      62 |
| Enabled and validated constraints |      62 |
| Explicit indexes                  |      12 |
| Database views                    |       3 |

The staging and final booking counts match, and foreign key validation confirmed that there are no orphan records.

## 9. Constraint Testing

The database was tested using invalid INSERT and DELETE operations.

The tests demonstrated that:

- NOT NULL constraints reject missing required values.
- UNIQUE constraints reject duplicate values.
- FOREIGN KEY constraints reject invalid references.
- CHECK constraints reject invalid data values.
- CASCADE, SET NULL, and NO ACTION delete rules behave as expected.

The corresponding Oracle error messages were recorded as evidence.

## 10. Project Folder Structure

```text
Phase 4/
│
├── README.md
│
├── docs/
│   └── design/
│       ├── final_erd.png
│       ├── Hotel Management System ERD.drawio(1).png
│       └── data_dictionary.md
│
├── database/
│   ├── ddl/
│   │   ├── 01_create_tables.sql
│   │   ├── 02_constraints.sql
│   │   ├── 03_indexes.sql
│   │   └── 04_views.sql
│   │
│   ├── dml/
│   │   ├── 05_staging_load.sql
│   │   ├── 06_clean.sql
│   │   └── 07_load_tables.sql
│   │
│   └── tests/
│       ├── 08_constraint_tests.sql
│       ├── 09_cascade_tests.sql
│       └── 10_validation.sql
│
├── queries/
│   └── test_queries.sql
│
└── screenshots/
```

## 11. Conclusion

Phase IV successfully implemented the relational database structure, loaded and cleaned the dataset, enforced data integrity through constraints, and improved query performance using indexes and views.

The final database contains **87,396 booking records**, with all 62 table constraints enabled and validated and no orphan foreign key records.

This phase provides a validated database foundation for the next stage of the Hotel Management System project.

