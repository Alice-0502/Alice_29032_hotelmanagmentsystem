# DATA DICTIONARY
## Hotel Management System – Phase 4

## 1. Introduction

A data dictionary describes the structure of a database, including its tables, columns, data types, primary keys, foreign keys, constraints and relationships.

This document describes the Oracle database structure for the Hotel Management System. It extends the Phase II data dictionary by providing detailed table justifications, column definitions, normalization explanations and referential action decisions.

The database is based on the Hotel Booking Demand Dataset and consists of nine main tables.

## 2. Database Design and Normalization

The database is designed using Third Normal Form (3NF).

- **First Normal Form (1NF):** Each column contains atomic values, and each table has a primary key.
- **Second Normal Form (2NF):** All non-key attributes depend on the whole primary key. The tables use single-column primary keys.
- **Third Normal Form (3NF):** Non-key attributes depend only on their table's primary key. Repeated descriptive information is separated into lookup tables.

The HOTEL, COUNTRY, MEAL, ROOM_TYPE, MARKET_SEGMENT, DISTRIBUTION_CHANNEL, AGENT and COMPANY tables reduce repeated information in the BOOKING table.

## 3. Table Justifications and Data Dictionary

### 3.1 HOTEL

**Purpose:** Stores hotel types represented in the dataset, such as City Hotel and Resort Hotel.

**Normalization:** Stores hotel names separately to avoid repeating hotel descriptions in every booking.

**Key choice:** Uses a surrogate primary key because hotel names are descriptive values rather than ideal identifiers.

| Column | Data Type | Null? | Constraint | Why / Description |
|---|---|---|---|---|
| hotel_id | NUMBER(10) | No | PK, Identity | Unique identifier for each hotel type. |
| hotel_name | VARCHAR2(50) | No | UNIQUE, NOT NULL | Stores the hotel type and prevents duplicate names. |

### 3.2 COUNTRY

**Purpose:** Stores country codes associated with hotel bookings.

**Normalization:** Separates country information from booking records to avoid repeated country codes.

**Key choice:** Uses an internal surrogate key, while country_code is unique.

| Column | Data Type | Null? | Constraint | Why / Description |
|---|---|---|---|---|
| country_id | NUMBER(10) | No | PK, Identity | Unique identifier for each country record. |
| country_code | VARCHAR2(10) | No | UNIQUE, NOT NULL | Stores the original country code from the dataset. |

### 3.3 MEAL

**Purpose:** Stores meal categories selected during hotel bookings.

**Normalization:** Separates meal categories into their own table to reduce repeated values.

**Key choice:** Uses a surrogate primary key and a unique meal code.

| Column | Data Type | Null? | Constraint | Why / Description |
|---|---|---|---|---|
| meal_id | NUMBER(10) | No | PK, Identity | Unique identifier for each meal category. |
| meal_code | VARCHAR2(10) | No | UNIQUE, NOT NULL | Stores the meal category code from the dataset. |

### 3.4 ROOM_TYPE

**Purpose:** Stores room categories appearing in the dataset.

**Normalization:** Separates room type descriptions from bookings. This prevents repeated room category information.

**Key choice:** Uses a surrogate primary key. The room type code must be unique.

| Column | Data Type | Null? | Constraint | Why / Description |
|---|---|---|---|---|
| room_type_id | NUMBER(10) | No | PK, Identity | Unique identifier for each room type. |
| room_type_code | VARCHAR2(10) | No | UNIQUE, NOT NULL | Stores the original room category code. |

### 3.5 MARKET_SEGMENT

**Purpose:** Stores the market segments through which hotel bookings are classified.

**Normalization:** Separates market segment descriptions from individual booking records.

**Key choice:** Uses a surrogate primary key and a unique segment name.

| Column | Data Type | Null? | Constraint | Why / Description |
|---|---|---|---|---|
| segment_id | NUMBER(10) | No | PK, Identity | Unique identifier for each market segment. |
| segment_name | VARCHAR2(50) | No | UNIQUE, NOT NULL | Stores the market segment name. |

### 3.6 DISTRIBUTION_CHANNEL

**Purpose:** Stores the channels used to make hotel bookings.

**Normalization:** Separates distribution channel information to avoid repeating channel names.

**Key choice:** Uses a surrogate primary key and a unique channel name.

| Column | Data Type | Null? | Constraint | Why / Description |
|---|---|---|---|---|
| channel_id | NUMBER(10) | No | PK, Identity | Unique identifier for each distribution channel. |
| channel_name | VARCHAR2(50) | No | UNIQUE, NOT NULL | Stores the name of the booking channel. |

### 3.7 AGENT

**Purpose:** Stores travel agent identifiers associated with bookings.

**Normalization:** Separates agent identifiers from booking information to reduce repeated values.

**Key choice:** Uses an internal surrogate primary key while preserving the original dataset identifier as a unique value.

| Column | Data Type | Null? | Constraint | Why / Description |
|---|---|---|---|---|
| agent_id | NUMBER(10) | No | PK, Identity | Internal identifier for each agent. |
| source_agent_id | NUMBER(10) | No | UNIQUE, NOT NULL | Preserves the original agent identifier from the dataset. |

### 3.8 COMPANY

**Purpose:** Stores company identifiers associated with hotel bookings.

**Normalization:** Separates company identifiers from booking records to avoid repeating company information.

**Key choice:** Uses an internal surrogate primary key and preserves the original company identifier as a unique value.

| Column | Data Type | Null? | Constraint | Why / Description |
|---|---|---|---|---|
| company_id | NUMBER(10) | No | PK, Identity | Internal identifier for each company. |
| source_company_id | NUMBER(10) | No | UNIQUE, NOT NULL | Preserves the original company identifier from the dataset. |

### 3.9 BOOKING

**Purpose:** Stores individual hotel booking records and connects them to the related hotel, country, meal, room type, market segment, distribution channel, agent and company tables.

**Normalization:** Stores booking-specific information while referencing descriptive information through foreign keys. This reduces duplication and maintains consistency.

**Key choice:** Uses an automatically generated identity primary key because the original Kaggle dataset does not provide a unique booking identifier.

| Column | Data Type | Null? | Constraint | Why / Description |
|---|---|---|---|---|
| booking_id | NUMBER(10) | No | PK, Identity | Automatically generated unique booking identifier. |
| hotel_id | NUMBER(10) | No | FK, NOT NULL | Identifies the hotel type associated with the booking. |
| country_id | NUMBER(10) | Yes | FK | Identifies the country associated with the booking. |
| meal_id | NUMBER(10) | No | FK, NOT NULL | Identifies the selected meal category. |
| reserved_room_type_id | NUMBER(10) | No | FK, NOT NULL | Identifies the room type originally reserved. |
| assigned_room_type_id | NUMBER(10) | No | FK, NOT NULL | Identifies the room type actually assigned. |
| segment_id | NUMBER(10) | Yes | FK | Identifies the market segment. |
| channel_id | NUMBER(10) | Yes | FK | Identifies the distribution channel. |
| agent_id | NUMBER(10) | Yes | FK | Identifies the travel agent, when available. |
| company_id | NUMBER(10) | Yes | FK | Identifies the company, when available. |
| is_canceled | NUMBER(1) | No | NOT NULL, CHECK | Indicates whether the booking was cancelled (0 or 1). |
| lead_time | NUMBER(10) | No | NOT NULL, CHECK | Number of days between booking and arrival. |
| arrival_date_year | NUMBER(4) | No | NOT NULL | Year of arrival. |
| arrival_date_month | VARCHAR2(20) | No | NOT NULL | Month of arrival. |
| arrival_date_week_number | NUMBER(2) | No | NOT NULL | Week number of arrival. |
| arrival_date_day_of_month | NUMBER(2) | No | NOT NULL | Day of the month of arrival. |
| stays_in_weekend_nights | NUMBER(5) | No | DEFAULT, CHECK | Number of weekend nights booked. |
| stays_in_week_nights | NUMBER(5) | No | DEFAULT, CHECK | Number of weekday nights booked. |
| adults | NUMBER(5) | No | DEFAULT, CHECK | Number of adults included in the booking. |
| children | NUMBER(5,2) | Yes | CHECK | Number of children included in the booking. |
| babies | NUMBER(5) | No | DEFAULT, CHECK | Number of babies included in the booking. |
| is_repeated_guest | NUMBER(1) | No | DEFAULT, CHECK | Indicates whether the customer is a returning guest (0 or 1). |
| previous_cancellations | NUMBER(5) | No | DEFAULT, CHECK | Number of previous cancellations by the customer. |
| previous_bookings_not_canceled | NUMBER(5) | No | DEFAULT, CHECK | Number of previous bookings that were not cancelled. |
| booking_changes | NUMBER(5) | No | DEFAULT, CHECK | Number of changes made to the booking. |
| deposit_type | VARCHAR2(30) | No | NOT NULL | Describes the deposit category. |
| days_in_waiting_list | NUMBER(5) | No | DEFAULT, CHECK | Number of days spent on the waiting list. |
| customer_type | VARCHAR2(50) | No | NOT NULL | Describes the customer type. |
| adr | NUMBER(10,2) | No | NOT NULL, CHECK | Average daily rate associated with the booking. |
| required_car_parking_spaces | NUMBER(5) | No | DEFAULT, CHECK | Number of parking spaces required. |
| total_of_special_requests | NUMBER(5) | No | DEFAULT, CHECK | Total number of special requests. |
| reservation_status | VARCHAR2(30) | No | NOT NULL | Describes the final reservation status. |
| reservation_status_date | DATE | No | NOT NULL | Date associated with the reservation status. |

**Note:** The final nullability and default definitions will be implemented according to the actual source data during the staging and cleaning process.

## 4. Primary Keys

| Table | Primary Key |
|---|---|
| HOTEL | hotel_id |
| COUNTRY | country_id |
| MEAL | meal_id |
| ROOM_TYPE | room_type_id |
| MARKET_SEGMENT | segment_id |
| DISTRIBUTION_CHANNEL | channel_id |
| AGENT | agent_id |
| COMPANY | company_id |
| BOOKING | booking_id |

All primary keys will be implemented as identity columns in Oracle.

## 5. Foreign Keys and Relationships

| Foreign Key | Referenced Table | Referenced Column |
|---|---|---|
| fk_booking_hotel | HOTEL | hotel_id |
| fk_booking_country | COUNTRY | country_id |
| fk_booking_meal | MEAL | meal_id |
| fk_booking_reserved_room | ROOM_TYPE | room_type_id |
| fk_booking_assigned_room | ROOM_TYPE | room_type_id |
| fk_booking_segment | MARKET_SEGMENT | segment_id |
| fk_booking_channel | DISTRIBUTION_CHANNEL | channel_id |
| fk_booking_agent | AGENT | agent_id |
| fk_booking_company | COMPANY | company_id |

## 6. Unique and Check Constraints

### Unique Constraints

| Constraint Name | Table | Column | Purpose |
|---|---|---|---|
| uq_hotel_name | HOTEL | hotel_name | Prevents duplicate hotel names. |
| uq_country_code | COUNTRY | country_code | Prevents duplicate country codes. |
| uq_meal_code | MEAL | meal_code | Prevents duplicate meal codes. |
| uq_room_type_code | ROOM_TYPE | room_type_code | Prevents duplicate room type codes. |
| uq_market_segment_name | MARKET_SEGMENT | segment_name | Prevents duplicate market segment names. |
| uq_distribution_channel_name | DISTRIBUTION_CHANNEL | channel_name | Prevents duplicate channel names. |
| uq_agent_source_id | AGENT | source_agent_id | Prevents duplicate original agent identifiers. |
| uq_company_source_id | COMPANY | source_company_id | Prevents duplicate original company identifiers. |

### Check Constraints

| Constraint Name | Table | Rule | Purpose |
|---|---|---|---|
| ck_booking_is_canceled | BOOKING | is_canceled IN (0,1) | Allows only valid cancellation values. |
| ck_booking_repeated_guest | BOOKING | is_repeated_guest IN (0,1) | Allows only valid repeated guest values. |
| ck_booking_lead_time | BOOKING | lead_time >= 0 | Prevents negative lead times. |
| ck_booking_adults | BOOKING | adults >= 0 | Prevents negative adult counts. |
| ck_booking_children | BOOKING | children >= 0 | Prevents negative child counts. |
| ck_booking_babies | BOOKING | babies >= 0 | Prevents negative baby counts. |
| ck_booking_adr | BOOKING | adr >= 0 | Prevents negative average daily rates. |
| ck_booking_weekend_nights | BOOKING | stays_in_weekend_nights >= 0 | Prevents negative weekend night counts. |
| ck_booking_week_nights | BOOKING | stays_in_week_nights >= 0 | Prevents negative weekday night counts. |

## 7. Foreign-Key Decision Table

Oracle supports ON DELETE CASCADE and ON DELETE SET NULL. When no delete clause is specified, Oracle uses NO ACTION behavior.

| Foreign Key | Child Table | Parent Table | Rule Chosen | Reason |
|---|---|---|---|---|
| fk_booking_hotel | BOOKING | HOTEL | NO ACTION | Prevents deletion of hotel types that are referenced by booking records. |
| fk_booking_country | BOOKING | COUNTRY | NO ACTION | Preserves country information used by historical bookings. |
| fk_booking_meal | BOOKING | MEAL | NO ACTION | Prevents removal of meal categories referenced by bookings. |
| fk_booking_reserved_room | BOOKING | ROOM_TYPE | NO ACTION | Protects the original room type information. |
| fk_booking_assigned_room | BOOKING | ROOM_TYPE | NO ACTION | Protects assigned room type information. |
| fk_booking_segment | BOOKING | MARKET_SEGMENT | NO ACTION | Preserves market segment history. |
| fk_booking_channel | BOOKING | DISTRIBUTION_CHANNEL | NO ACTION | Preserves the channel associated with historical bookings. |
| fk_booking_agent | BOOKING | AGENT | ON DELETE SET NULL | Keeps booking records when an agent record is deleted. |
| fk_booking_company | BOOKING | COMPANY | ON DELETE SET NULL | Keeps booking records when a company record is deleted. |

**ON DELETE CASCADE consideration:** The current nine-table design does not contain a separate dependent child table that can safely use ON DELETE CASCADE without risking the deletion of historical booking records. A dependent child entity would need to be introduced if a suitable cascade relationship is required.

**ON UPDATE CASCADE:** Oracle does not support ON UPDATE CASCADE. Primary keys will therefore be treated as stable identifiers. If a key must be changed, the related records must be updated through a controlled transaction while maintaining referential integrity.

## 8. Relationship Summary

The database uses one-to-many relationships:

- One hotel type can have many bookings.
- One country can be associated with many bookings.
- One meal category can appear in many bookings.
- One room type can be reserved in many bookings.
- One room type can be assigned in many bookings.
- One market segment can classify many bookings.
- One distribution channel can be associated with many bookings.
- One agent can be associated with many bookings.
- One company can be associated with many bookings.

Agent and company relationships are optional because some bookings do not have an associated agent or company.

## 9. Conclusion

This data dictionary provides the detailed structure of the Hotel Management System database.

It documents the purpose of each table, normalization decisions, primary keys, foreign keys, data types, nullability and constraints.

It will serve as the main reference during Oracle table creation, constraint implementation, data loading and validation in Phase 4.

## 10. BOOKING_SPECIAL_REQUEST

**Purpose:** Stores individual special requests associated with a booking, such as late check-in or additional guest requirements.

| Column | Data Type | Nullability | Constraint | Description |
|---|---|---|---|---|
| request_id | NUMBER(10) | NOT NULL | Primary Key | Unique identifier for each special request. |
| booking_id | NUMBER(10) | NOT NULL | Foreign Key | Identifies the booking associated with the request. |
| request_description | VARCHAR2(255) | NOT NULL | NOT NULL | Describes the customer's special request. |

**Relationship:** One booking can have zero or many special requests. Each special request belongs to exactly one booking.

**Referential Action:** ON DELETE CASCADE. When a booking is deleted, its associated special requests are automatically deleted.
