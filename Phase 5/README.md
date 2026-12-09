# PHASE V: PL/SQL PROGRAMMING AND ANALYTICS

## 1. Project Information

- **Project Title:** Hotel Management System
- **Student Name:** UMUTONI HIGIRO Alice
- **Student ID:** 29032
- **Group:** A
- **Course:** INSY 8311 – Database Development with PL/SQL
- **Instructor:** Eric Maniraguha
- **Academic Year:** 2026–2027
- **Semester:** I

## 2. Introduction

Phase V focuses on implementing advanced database programming features using Oracle PL/SQL in the Hotel Management System.

The objective is to improve database operations through stored procedures, functions, packages, exception handling, transaction management, and analytical queries using window functions.

All PL/SQL objects were implemented and tested in the Oracle database.

## 3. Database Environment

- **Database:** Oracle Database
- **PDB:** A_29032_ALICE_HOTEL_DB
- **Schema:** ALICE_ADMIN
- **Programming Language:** PL/SQL
- **Development Tool:** SQL*Plus

## 4. Stored Procedures

Three stored procedures were implemented:

| Procedure | Description |
|---|---|
| `PR_CANCEL_BOOKING` | Cancels a booking and updates its reservation status. |
| `PR_UPDATE_BOOKING_ADR` | Updates the daily booking rate (ADR). |
| `PR_ADD_SPECIAL_REQUEST` | Adds a special request to an existing booking. |

The procedures include input validation and exception handling.

Transaction tests were performed using `COMMIT` and `ROLLBACK` to verify that changes could be reversed when required.

## 5. Stored Functions

Four functions were implemented:

| Function | Description |
|---|---|
| `FN_TOTAL_STAY_NIGHTS` | Calculates the total number of nights for a
