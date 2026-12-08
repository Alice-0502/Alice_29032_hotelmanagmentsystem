```sql
/*
Student Name: UMUTONI HIGIRO Alice
Student ID: 29032
Group: A
Project: Hotel Management System
Phase: IV - Database Constraints
*/

-- PRIMARY KEY CONSTRAINTS

ALTER TABLE HOTEL
ADD CONSTRAINT pk_hotel PRIMARY KEY (hotel_id);

ALTER TABLE COUNTRY
ADD CONSTRAINT pk_country PRIMARY KEY (country_id);

ALTER TABLE MEAL
ADD CONSTRAINT pk_meal PRIMARY KEY (meal_id);

ALTER TABLE ROOM_TYPE
ADD CONSTRAINT pk_room_type PRIMARY KEY (room_type_id);

ALTER TABLE MARKET_SEGMENT
ADD CONSTRAINT pk_market_segment PRIMARY KEY (segment_id);

ALTER TABLE DISTRIBUTION_CHANNEL
ADD CONSTRAINT pk_distribution_channel PRIMARY KEY (channel_id);

ALTER TABLE AGENT
ADD CONSTRAINT pk_agent PRIMARY KEY (agent_id);

ALTER TABLE COMPANY
ADD CONSTRAINT pk_company PRIMARY KEY (company_id);

ALTER TABLE BOOKING
ADD CONSTRAINT pk_booking PRIMARY KEY (booking_id);


-- FOREIGN KEY CONSTRAINTS

ALTER TABLE BOOKING
ADD CONSTRAINT fk_booking_hotel
FOREIGN KEY (hotel_id) REFERENCES HOTEL(hotel_id);

ALTER TABLE BOOKING
ADD CONSTRAINT fk_booking_country
FOREIGN KEY (country_id) REFERENCES COUNTRY(country_id);

ALTER TABLE BOOKING
ADD CONSTRAINT fk_booking_meal
FOREIGN KEY (meal_id) REFERENCES MEAL(meal_id);

ALTER TABLE BOOKING
ADD CONSTRAINT fk_booking_reserved_room
FOREIGN KEY (reserved_room_type_id)
REFERENCES ROOM_TYPE(room_type_id);

ALTER TABLE BOOKING
ADD CONSTRAINT fk_booking_assigned_room
FOREIGN KEY (assigned_room_type_id)
REFERENCES ROOM_TYPE(room_type_id);

ALTER TABLE BOOKING
ADD CONSTRAINT fk_booking_segment
FOREIGN KEY (segment_id) REFERENCES MARKET_SEGMENT(segment_id);

ALTER TABLE BOOKING
ADD CONSTRAINT fk_booking_channel
FOREIGN KEY (channel_id)
REFERENCES DISTRIBUTION_CHANNEL(channel_id);

ALTER TABLE BOOKING
ADD CONSTRAINT fk_booking_agent
FOREIGN KEY (agent_id) REFERENCES AGENT(agent_id)
ON DELETE SET NULL;

ALTER TABLE BOOKING
ADD CONSTRAINT fk_booking_company
FOREIGN KEY (company_id) REFERENCES COMPANY(company_id)
ON DELETE SET NULL;
```
-- NOT NULL CONSTRAINTS
ALTER TABLE HOTEL
MODIFY (hotel_name CONSTRAINT nn_hotel_name NOT NULL);

ALTER TABLE COUNTRY
MODIFY (country_code CONSTRAINT nn_country_code NOT NULL);

ALTER TABLE MEAL
MODIFY (meal_code CONSTRAINT nn_meal_code NOT NULL);

ALTER TABLE ROOM_TYPE
MODIFY (room_type_code CONSTRAINT nn_room_type_code NOT NULL);

ALTER TABLE MARKET_SEGMENT
MODIFY (segment_name CONSTRAINT nn_segment_name NOT NULL);

ALTER TABLE DISTRIBUTION_CHANNEL
MODIFY (channel_name CONSTRAINT nn_channel_name NOT NULL);


-- UNIQUE CONSTRAINTS
ALTER TABLE HOTEL
ADD CONSTRAINT uq_hotel_hotel_name UNIQUE (hotel_name);

ALTER TABLE COUNTRY
ADD CONSTRAINT uq_country_country_code UNIQUE (country_code);

ALTER TABLE MEAL
ADD CONSTRAINT uq_meal_meal_code UNIQUE (meal_code);

ALTER TABLE ROOM_TYPE
ADD CONSTRAINT uq_room_type_code UNIQUE (room_type_code);

ALTER TABLE MARKET_SEGMENT
ADD CONSTRAINT uq_market_segment_name UNIQUE (segment_name);

ALTER TABLE DISTRIBUTION_CHANNEL
ADD CONSTRAINT uq_distribution_channel_name UNIQUE (channel_name);

ALTER TABLE AGENT
ADD CONSTRAINT uq_agent_source_id UNIQUE (source_agent_id);

ALTER TABLE COMPANY
ADD CONSTRAINT uq_company_source_id UNIQUE (source_company_id);


-- CHECK CONSTRAINTS
ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_is_canceled CHECK (is_canceled IN (0,1));

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_repeated_guest CHECK (is_repeated_guest IN (0,1));

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_adults CHECK (adults >= 0);

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_children CHECK (children >= 0);

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_babies CHECK (babies >= 0);

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_lead_time CHECK (lead_time >= 0);

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_weekend_nights CHECK (stays_in_weekend_nights >= 0);

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_week_nights CHECK (stays_in_week_nights >= 0);

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_prev_cancellations CHECK (previous_cancellations >= 0);

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_prev_bookings CHECK (previous_bookings_not_canceled >= 0);

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_changes CHECK (booking_changes >= 0);

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_arrival_week CHECK (arrival_date_week_number BETWEEN 1 AND 53);

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_arrival_day CHECK (arrival_date_day_of_month BETWEEN 1 AND 31);

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_waiting_days CHECK (days_in_waiting_list >= 0);

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_parking CHECK (required_car_parking_spaces >= 0);

ALTER TABLE BOOKING
ADD CONSTRAINT ck_booking_special_requests CHECK (total_of_special_requests >= 0);

-- BOOKING SPECIAL REQUEST CONSTRAINTS

ALTER TABLE BOOKING_SPECIAL_REQUEST
ADD CONSTRAINT pk_booking_special_request
PRIMARY KEY (request_id);

ALTER TABLE BOOKING_SPECIAL_REQUEST
ADD CONSTRAINT fk_special_request_booking
FOREIGN KEY (booking_id)
REFERENCES BOOKING(booking_id)
ON DELETE CASCADE;
