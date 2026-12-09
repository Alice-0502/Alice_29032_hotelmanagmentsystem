# PHASE V – PL/SQL DESIGN AND DEVELOPMENT

**Project Title:** Hotel Management System  
**Student Name:** UMUTONI HIGIRO Alice  
**Student ID:** 29032  
**Group:** A  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Instructor:** Eric Maniraguha  
**Academic Year:** 2026–2027, Semester I  

## 1. Introduction

Phase V focuses on developing the business logic of the Hotel Management System using Oracle PL/SQL.

The implementation will use the tables created in Phase IV to manage booking records, calculate booking information, validate data, process multiple records and generate analytical reports.

The development will include procedures, functions, packages, explicit cursors, bulk processing, window functions, exception handling and transaction management.

## 2. Design Questions

### Question 1: Which business problem does each procedure and function solve, and why should that logic live in the database rather than in the application?

The procedures and functions will solve the following problems:

**Planned procedures:**

1. `pr_cancel_booking` – cancels a booking and updates its status.
2. `pr_update_booking_adr` – updates the average daily rate of a booking.
3. `pr_add_special_request` – adds a special request to a booking.

**Planned functions:**

1. `fn_total_stay_nights` – calculates the total number of nights for a booking.
2. `fn_booking_total_amount` – calculates the estimated booking amount using ADR and total nights.
3. `fn_hotel_booking_count` – returns the total number of bookings for a hotel.
4. `fn_booking_exists` – checks whether a booking exists.

This logic will live in the database to maintain consistency, enforce data integrity and allow different applications to reuse the same business rules.

### Question 2: How will your code keep working if the data type or size of a column changes later?

The implementation will use Oracle `%TYPE` and `%ROWTYPE` attributes.

- `%TYPE` will make variables and parameters inherit the data type of existing table columns.
- `%ROWTYPE` will allow variables to represent complete table rows.

This reduces hardcoding and makes the code easier to maintain when table definitions change.

### Question 3: Which values in your code might change in the future, and how will you avoid writing them directly into the code?

Values such as booking status, cancellation status, ADR and special-request descriptions may change.

To avoid hardcoding changing values:

- Use procedure parameters where appropriate.
- Use package constants for fixed business values.
- Retrieve relevant information from database tables.
- Keep business rules separate from the application interface.

### Question 4: Which Oracle errors can each subprogram raise, and how will you turn them into messages a user can understand?

The subprograms may encounter errors such as:

- `NO_DATA_FOUND` – when a requested booking or hotel does not exist.
- `D
