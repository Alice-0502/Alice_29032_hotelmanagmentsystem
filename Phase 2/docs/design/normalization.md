# DATABASE NORMALIZATION
## Hotel Management System

**Student Name:** UMUTONI HIGIRO Alice  
**Student ID:** 29032  
**Course:** INSY 8311 – Database Development with PL/SQL

---

# 1. Introduction

Database normalization is the process of organizing data into related tables to reduce data redundancy, improve data consistency and maintain database integrity.

This section demonstrates the normalization of the Hotel Booking Demand Dataset through the following stages:

- Unnormalized Form (UNF)
- First Normal Form (1NF)
- Second Normal Form (2NF)
- Third Normal Form (3NF)

The original dataset contains 119,390 records and 32 columns. Each record represents one hotel booking.

A generated BOOKING_ID will be introduced as a unique primary key because the original dataset does not provide a booking identification column.

# 2. Unnormalized Form (UNF)

The original dataset is stored in a single CSV file called `hotel_bookings.csv`.

It contains booking information such as hotel type, arrival dates, guest numbers, meal preferences, booking channels, room types, payments and reservation status.

The following are five sample records selected from the original dataset.

| Hotel | Arrival Year | Month | Adults | Country | Meal | Reserved Room | Deposit Type |
|---|---:|---|---:|---|---|---|---|
| Resort Hotel | 2015 | July | 2 | PRT | BB | C | No Deposit |
| Resort Hotel | 2015 | July | 2 | PRT | BB | C | No Deposit |
| Resort Hotel | 2015 | July | 1 | GBR | BB | A | No Deposit |
| Resort Hotel | 2015 | July | 1 | GBR | BB | A | No Deposit |
| Resort Hotel | 2015 | July | 2 | GBR | BB | A | No Deposit |

### Problems identified

- All booking information is stored in one wide table.
- Hotel, country, meal and room information is repeated across multiple records.
- Repeated descriptive values increase storage redundancy.
- Changes to repeated information may require updates in multiple records.

**Note:** The original CSV already contains atomic values and does not show a repeating group inside an individual record. Therefore, the UNF stage describes the original wide structure rather than an artificially created repeating group.

# 3. First Normal Form (1NF)

A table is in First Normal Form when:

- Each column contains a single value.
- Each row represents one record.
- Each record can be uniquely identified.
- There are no repeating groups.

### Transformation

The original CSV already satisfies the atomic-value requirement of 1NF.

A new BOOKING_ID column is introduced to uniquely identify each booking.

The table is named BOOKING_1NF.

### BOOKING_1NF – Sample Records

| Booking_ID | Hotel | Arrival Year | Month | Adults | Country | Meal | Reserved Room |
|---|---|---:|---|---:|---|---|---|
| 1 | Resort Hotel | 2015 | July | 2 | PRT | BB | C |
| 2 | Resort Hotel | 2015 | July | 2 | PRT | BB | C |
| 3 | Resort Hotel | 2015 | July | 1 | GBR | BB | A |
| 4 | Resort Hotel | 2015 | July | 1 | GBR | BB | A |
| 5 | Resort Hotel | 2015 | July | 2 | GBR | BB | A |

**Primary Key:** Booking_ID

### Result

The table now has a unique identifier for every booking, and each field contains a single value.

The dataset satisfies First Normal Form.

# 4. Second Normal Form (2NF)

A table is in Second Normal Form when:

- It is already in 1NF.
- Every non-key attribute depends on the whole primary key.
- There are no partial dependencies.

### Transformation

Since BOOKING_1NF uses a single-column primary key (Booking_ID), partial dependencies cannot occur.

Therefore, the table already satisfies 2NF.

For the logical design, booking information can be organized into related tables:

### BOOKING

| Booking_ID | Hotel | Arrival Year | Month | Adults | Children | Country | Meal |
|---|---|---:|---|---:|---:|---|---|
| 1 | Resort Hotel | 2015 | July | 2 | 0 | PRT | BB |
| 2 | Resort Hotel | 2015 | July | 2 | 0 | PRT | BB |
| 3 | Resort Hotel | 2015 | July | 1 | 0 | GBR | BB |
| 4 | Resort Hotel | 2015 | July | 1 | 0 | GBR | BB |
| 5 | Resort Hotel | 2015 | July | 2 | 0 | GBR | BB |

### BOOKING_DETAILS

| Booking_ID | Reserved Room | Deposit Type | ADR |
|---|---|---|---:|
| 1 | C | No Deposit | 0.00 |
| 2 | C | No Deposit | 0.00 |
| 3 | A | No Deposit | 75.00 |
| 4 | A | No Deposit | 75.00 |
| 5 | A | No Deposit | 98.00 |

**Primary Key:** Booking_ID

**Foreign Key:** Booking_ID in BOOKING_DETAILS references BOOKING.

### Dependency Explanation

The original table uses a single-column primary key. Therefore, there are no partial dependencies to remove.

The separation of booking information and booking details is an organizational design choice, not a correction of a partial dependency.

# 5. Third Normal Form (3NF)

A table is in Third Normal Form when:

- It is already in 2NF.
- It contains no transitive dependencies.
- Non-key attributes depend directly on the primary key.

### Transformation

Repeated descriptive information can be separated into reference tables.

For example, hotel types, countries, meal categories and room categories can be stored separately and referenced using foreign keys.

The following tables represent the proposed 3NF logical design.

### HOTEL

| Hotel_ID | Hotel_Name |
|---|---|
| 1 | Resort Hotel |
| 2 | City Hotel |

### COUNTRY

| Country_ID | Country_Code |
|---|---|
| 1 | PRT |
| 2 | GBR |

### MEAL

| Meal_ID | Meal_Code |
|---|---|
| 1 | BB |
| 2 | HB |

### ROOM_TYPE

| Room_Type_ID | Room_Code |
|---|---|
| 1 | A |
| 2 | C |

### BOOKING

| Booking_ID | Hotel_ID | Country_ID | Meal_ID | Room_Type_ID | Adults | Arrival Year |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 | 2 | 2 | 2015 |
| 2 | 1 | 1 | 1 | 2 | 2 | 2015 |
| 3 | 1 | 2 | 1 | 1 | 1 | 2015 |
| 4 | 1 | 2 | 1 | 1 | 1 | 2015 |
| 5 | 1 | 2 | 1 | 1 | 2 | 2015 |

### Dependency Explanation

Repeated descriptive values are moved into separate reference tables.

For example:

- Hotel_ID identifies the hotel name.
- Country_ID identifies the country code.
- Meal_ID identifies the meal category.
- Room_Type_ID identifies the room category.

This reduces repeated descriptive information in the BOOKING table.

The dependency being addressed is the repeated storage of descriptive values. The reference tables provide a separate location for those values.

**Important:** The dataset does not provide official IDs for these categories. The IDs shown above are proposed surrogate identifiers for the logical database design.

# 6. Summary of Normalization

| Normal Form | Transformation | Result |
|---|---|---|
| UNF | Original wide CSV dataset | Booking information stored in one table |
| 1NF | Introduced BOOKING_ID and maintained atomic values | Each booking has a unique identifier |
| 2NF | Checked for partial dependencies | No partial dependencies because the key is a single column |
| 3NF | Separated repeated descriptive categories into reference tables | Reduced descriptive data repetition |

# 7. Conclusion

The normalization process provides a structured approach to organizing hotel booking information.

The original dataset already contains atomic values, so it satisfies the main requirement of 1NF. Since a single-column primary key is introduced, there are no partial dependencies to remove in 2NF.

The proposed 3NF design separates repeated descriptive categories into reference tables, reducing redundancy and improving data organization.

This logical design provides a foundation for implementing related database tables and relationships in Oracle.

The dataset mainly represents room bookings. Additional facility and service reservation data will be required to fully support the proposed Hotel Management System, which focuses on conference halls, wedding venues, banquet halls, restaurant tables and spa services.
