```sql
-- HOTEL MANAGEMENT SYSTEM
-- PHASE IV: INDEX CREATION

-- 1. FOREIGN KEY INDEXES

CREATE INDEX idx_booking_hotel
ON BOOKING(hotel_id)
TABLESPACE HOTEL_IDX;

CREATE INDEX idx_booking_country
ON BOOKING(country_id)
TABLESPACE HOTEL_IDX;

CREATE INDEX idx_booking_meal
ON BOOKING(meal_id)
TABLESPACE HOTEL_IDX;

CREATE INDEX idx_booking_reserved_room
ON BOOKING(reserved_room_type_id)
TABLESPACE HOTEL_IDX;

CREATE INDEX idx_booking_assigned_room
ON BOOKING(assigned_room_type_id)
TABLESPACE HOTEL_IDX;

CREATE INDEX idx_booking_segment
ON BOOKING(segment_id)
TABLESPACE HOTEL_IDX;

CREATE INDEX idx_booking_channel
ON BOOKING(channel_id)
TABLESPACE HOTEL_IDX;

CREATE INDEX idx_booking_agent
ON BOOKING(agent_id)
TABLESPACE HOTEL_IDX;

CREATE INDEX idx_booking_company
ON BOOKING(company_id)
TABLESPACE HOTEL_IDX;

CREATE INDEX idx_special_request_booking
ON BOOKING_SPECIAL_REQUEST(booking_id)
TABLESPACE HOTEL_IDX;


-- 2. COMPOSITE INDEX

CREATE INDEX idx_booking_arrival_date
ON BOOKING(arrival_date_year, arrival_date_month, arrival_date_day_of_month)
TABLESPACE HOTEL_IDX;


-- 3. UNIQUE FUNCTION-BASED INDEX

CREATE UNIQUE INDEX uq_country_upper_code
ON COUNTRY(UPPER(country_code))
TABLESPACE HOTEL_IDX;
```
