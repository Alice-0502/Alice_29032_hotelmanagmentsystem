# DATA DICTIONARY
## Hotel Management System

**Student Name:** UMUTONI HIGIRO Alice  
**Student ID:** 29032  
**Course:** INSY 8311 – Database Development with PL/SQL

## 1. Introduction

A data dictionary describes the structure of a database by providing information about its tables, columns, data types, primary keys and foreign keys.

This document describes the proposed database structure derived from the Hotel Booking Demand Dataset.

The database consists of nine related tables designed to organize hotel booking information and reduce data redundancy.

## 2. Database Tables

### 2.1 HOTEL

**Purpose:** Stores information about hotel types.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| hotel_id | NUMBER | Primary Key | Unique hotel identifier. |
| hotel_name | VARCHAR2(50) | UNIQUE, NOT NULL | Name of the hotel type. |

### 2.2 COUNTRY

**Purpose:** Stores country information associated with hotel bookings.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| country_id | NUMBER | Primary Key | Unique country identifier. |
| country_code | VARCHAR2(10) | UNIQUE, NOT NULL | Country code. |

### 2.3 MEAL

**Purpose:** Stores meal categories selected during hotel bookings.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| meal_id | NUMBER | Primary Key | Unique meal identifier. |
| meal_code | VARCHAR2(10) | UNIQUE, NOT NULL | Meal category code. |

### 2.4 ROOM_TYPE

**Purpose:** Stores different room categories appearing in the dataset.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| room_type_id | NUMBER | Primary Key | Unique room type identifier. |
| room_type_code | VARCHAR2(10) | UNIQUE, NOT NULL | Room category code. |

### 2.5 MARKET_SEGMENT

**Purpose:** Stores the different market segments through which bookings are made.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| segment_id | NUMBER | Primary Key | Unique segment identifier. |
| segment_name | VARCHAR2(50) | UNIQUE, NOT NULL | Name of the market segment. |

### 2.6 DISTRIBUTION_CHANNEL

**Purpose:** Stores the channels used to make hotel bookings.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| channel_id | NUMBER | Primary Key | Unique channel identifier. |
| channel_name | VARCHAR2(50) | UNIQUE, NOT NULL | Name of the distribution channel. |

### 2.7 AGENT

**Purpose:** Stores travel agent identifiers associated with bookings.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| agent_id | NUMBER | Primary Key | Unique internal agent identifier. |
| source_agent_id | NUMBER | UNIQUE, NOT NULL | Original agent identifier from the dataset. |

### 2.8 COMPANY

**Purpose:** Stores company identifiers associated with bookings.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| company_id | NUMBER | Primary Key | Unique internal company identifier. |
| source_company_id | NUMBER | UNIQUE, NOT NULL | Original company identifier from the dataset. |

### 2.9 BOOKING

**Purpose:** Stores hotel booking information and connects bookings to the other database tables.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| booking_id | NUMBER | Primary Key | Unique booking identifier. |
| hotel_id | NUMBER | Foreign Key | References HOTEL. |
| country_id | NUMBER | Foreign Key | References COUNTRY. |
| meal_id | NUMBER | Foreign Key | References MEAL. |
| reserved_room_type_id | NUMBER | Foreign Key | References ROOM_TYPE. |
| assigned_room_type_id | NUMBER | Foreign Key | References ROOM_TYPE. |
| segment_id | NUMBER | Foreign Key | References MARKET_SEGMENT. |
| channel_id | NUMBER | Foreign Key | References DISTRIBUTION_CHANNEL. |
| agent_id | NUMBER | Foreign Key, Nullable | References AGENT. |
| company_id | NUMBER | Foreign Key, Nullable | References COMPANY. |
| is_canceled | NUMBER(1) | NOT NULL | Indicates whether the booking was cancelled. |
| lead_time | NUMBER | | Number of days between booking and arrival. |
| arrival_date_year | NUMBER(4) | | Year of arrival. |
| arrival_date_month | VARCHAR2(20) | | Month of arrival. |
| arrival_date_week_number | NUMBER(2) | | Arrival week number. |
| arrival_date_day_of_month | NUMBER(2) | | Day of arrival. |
| stays_in_weekend_nights | NUMBER | | Number of weekend nights. |
| stays_in_week_nights | NUMBER | | Number of weekday nights. |
| adults | NUMBER | | Number of adults. |
| children | NUMBER(5,2) | Nullable | Number of children. |
| babies | NUMBER | | Number of babies. |
| is_repeated_guest | NUMBER(1) | | Indicates whether the customer is a returning guest. |
| previous_cancellations | NUMBER | | Previous cancelled bookings. |
| previous_bookings_not_canceled | NUMBER | | Previous bookings that were not cancelled. |
| booking_changes | NUMBER | | Number of booking changes. |
| deposit_type | VARCHAR2(30) | | Type of deposit required. |
| days_in_waiting_list | NUMBER | | Number of days spent on the waiting list. |
| customer_type | VARCHAR2(50) | | Type of customer. |
| adr | NUMBER(10,2) | | Average daily rate. |
| required_car_parking_spaces | NUMBER | | Number of required parking spaces. |
| total_of_special_requests | NUMBER | | Total number of special requests. |
| reservation_status | VARCHAR2(30) | | Current reservation status. |
| reservation_status_date | DATE | | Date of the reservation status. |

## 3. Primary Keys

Primary keys uniquely identify records in each database table.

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

## 4. Foreign Keys and Relationships

Foreign keys establish relationships between the tables.

| Foreign Key | Referenced Table | Referenced Column |
|---|---|---|
| BOOKING.hotel_id | HOTEL | hotel_id |
| BOOKING.country_id | COUNTRY | country_id |
| BOOKING.meal_id | MEAL | meal_id |
| BOOKING.reserved_room_type_id | ROOM_TYPE | room_type_id |
| BOOKING.assigned_room_type_id | ROOM_TYPE | room_type_id |
| BOOKING.segment_id | MARKET_SEGMENT | segment_id |
| BOOKING.channel_id | DISTRIBUTION_CHANNEL | channel_id |
| BOOKING.agent_id | AGENT | agent_id |
| BOOKING.company_id | COMPANY | company_id |

## 5. Relationship Summary

The database uses one-to-many relationships.

- One hotel can have many bookings.
- One country can be associated with many bookings.
- One meal category can appear in many bookings.
- One room type can be reserved or assigned in many bookings.
- One market segment can classify many bookings.
- One distribution channel can be associated with many bookings.
- One agent can be associated with many bookings.
- One company can be associated with many bookings.

Each booking references the appropriate records in the related tables.

## 6. Conclusion

The data dictionary provides a detailed description of the proposed database structure.

It identifies the attributes, data types, primary keys and foreign keys required to organize hotel booking information.

It will serve as a reference during the Oracle database implementation stage.

The proposed schema is derived from the Hotel Booking Demand Dataset. Additional tables will be introduced when implementing the project's specific facility and service reservation requirements.
