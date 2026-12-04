# RAW DATA FIELD MAPPING
## Hotel Management System

**Student Name:** UMUTONI HIGIRO Alice  
**Student ID:** 29032  
**Dataset:** Hotel Booking Demand Dataset

### 1. Introduction

Field mapping identifies where each column in the original hotel_bookings.csv dataset will be stored in the proposed relational database.

The original dataset contains 32 columns. These fields are mapped to their corresponding tables and columns to support database organization, reduce unnecessary repetition and prepare the data for implementation.

### 2. Field Mapping Table

| No. | Original CSV Field | Target Table | Target Column | Data Type / Conversion |
|---:|---|---|---|---|
| 1 | hotel | HOTEL | hotel_name | VARCHAR |
| 2 | is_canceled | BOOKING | is_canceled | NUMBER(1) |
| 3 | lead_time | BOOKING | lead_time | NUMBER |
| 4 | arrival_date_year | BOOKING | arrival_year | NUMBER |
| 5 | arrival_date_month | BOOKING | arrival_month | VARCHAR |
| 6 | arrival_date_week_number | BOOKING | arrival_week_number | NUMBER |
| 7 | arrival_date_day_of_month | BOOKING | arrival_day | NUMBER |
| 8 | stays_in_weekend_nights | BOOKING | weekend_nights | NUMBER |
| 9 | stays_in_week_nights | BOOKING | week_nights | NUMBER |
| 10 | adults | BOOKING | adults | NUMBER |
| 11 | children | BOOKING | children | NUMBER |
| 12 | babies | BOOKING | babies | NUMBER |
| 13 | meal | MEAL | meal_code | VARCHAR |
| 14 | country | COUNTRY | country_code | VARCHAR |
| 15 | market_segment | MARKET_SEGMENT | segment_name | VARCHAR |
| 16 | distribution_channel | DISTRIBUTION_CHANNEL | channel_name | VARCHAR |
| 17 | is_repeated_guest | BOOKING | is_repeated_guest | NUMBER(1) |
| 18 | previous_cancellations | BOOKING | previous_cancellations | NUMBER |
| 19 | previous_bookings_not_canceled | BOOKING | previous_bookings_not_canceled | NUMBER |
| 20 | reserved_room_type | ROOM_TYPE | reserved_room_code | VARCHAR |
| 21 | assigned_room_type | ROOM_TYPE | assigned_room_code | VARCHAR |
| 22 | booking_changes | BOOKING | booking_changes | NUMBER |
| 23 | deposit_type | BOOKING | deposit_type | VARCHAR |
| 24 | agent | AGENT | agent_code | NUMBER |
| 25 | company | COMPANY | company_code | NUMBER |
| 26 | days_in_waiting_list | BOOKING | days_in_waiting_list | NUMBER |
| 27 | customer_type | BOOKING | customer_type | VARCHAR |
| 28 | adr | BOOKING | average_daily_rate | NUMBER |
| 29 | required_car_parking_spaces | BOOKING | parking_spaces | NUMBER |
| 30 | total_of_special_requests | BOOKING | special_requests | NUMBER |
| 31 | reservation_status | BOOKING | reservation_status | VARCHAR |
| 32 | reservation_status_date | BOOKING | reservation_status_date | DATE |

### 3. Data Type Conversions

Some fields require conversion before they can be stored in Oracle.

| Original Field | Original Format | Target Format | Reason |
|---|---|---|---|
| is_canceled | Integer (0 or 1) | NUMBER(1) | Represents booking cancellation status. |
| is_repeated_guest | Integer (0 or 1) | NUMBER(1) | Represents repeated guest status. |
| arrival_date_year | Integer | NUMBER | Stores the arrival year. |
| arrival_date_month | Text | VARCHAR2 | Stores the month name. |
| children | Decimal-capable numeric value | NUMBER | Stores the number of children. |
| adr | Decimal number | NUMBER | Stores the average daily rate. |
| reservation_status_date | Date text | DATE | Requires date conversion during cleaning. |

The arrival year, month and day fields can also be combined to construct a complete arrival date during data cleaning.

### 4. Fields Requiring Special Attention

- **agent:** Contains missing values and represents an agent identifier.
- **company:** Contains many missing values and represents a company identifier.
- **country:** Contains missing country codes.
- **children:** Contains missing values and requires validation.
- **reservation_status_date:** Requires conversion into an Oracle DATE value.
- **reserved_room_type and assigned_room_type:** Both represent room categories, so they can reference the same ROOM_TYPE table using different foreign keys.

### 5. Fields Not Dropped

All 32 original CSV fields are retained in the proposed mapping.

No original field is intentionally discarded at this design stage.

### 6. Conclusion

The field mapping establishes how the original dataset will be distributed across related relational tables.

It provides a guide for database creation, data cleaning and loading during the implementation phase. It also ensures that every original CSV field has a documented destination.
