/*
Student Name: UMUTONI HIGIRO Alice
Student ID: 29032
Group: A
Project: Hotel Management System
Phase: IV - Create Database Tables
*/

-- 1. HOTEL
CREATE TABLE HOTEL (
    hotel_id NUMBER(10) GENERATED ALWAYS AS IDENTITY,
    hotel_name VARCHAR2(50)
) TABLESPACE hotel_data;

-- 2. COUNTRY
CREATE TABLE COUNTRY (
    country_id NUMBER(10) GENERATED ALWAYS AS IDENTITY,
    country_code VARCHAR2(10)
) TABLESPACE hotel_data;

-- 3. MEAL
CREATE TABLE MEAL (
    meal_id NUMBER(10) GENERATED ALWAYS AS IDENTITY,
    meal_code VARCHAR2(10)
) TABLESPACE hotel_data;

-- 4. ROOM_TYPE
CREATE TABLE ROOM_TYPE (
    room_type_id NUMBER(10) GENERATED ALWAYS AS IDENTITY,
    room_type_code VARCHAR2(10)
) TABLESPACE hotel_data;

-- 5. MARKET_SEGMENT
CREATE TABLE MARKET_SEGMENT (
    segment_id NUMBER(10) GENERATED ALWAYS AS IDENTITY,
    segment_name VARCHAR2(50)
) TABLESPACE hotel_data;

-- 6. DISTRIBUTION_CHANNEL
CREATE TABLE DISTRIBUTION_CHANNEL (
    channel_id NUMBER(10) GENERATED ALWAYS AS IDENTITY,
    channel_name VARCHAR2(50)
) TABLESPACE hotel_data;

-- 7. AGENT
CREATE TABLE AGENT (
    agent_id NUMBER(10) GENERATED ALWAYS AS IDENTITY,
    source_agent_id NUMBER(10)
) TABLESPACE hotel_data;

-- 8. COMPANY
CREATE TABLE COMPANY (
    company_id NUMBER(10) GENERATED ALWAYS AS IDENTITY,
    source_company_id NUMBER(10)
) TABLESPACE hotel_data;

-- 9. BOOKING
CREATE TABLE BOOKING (
    booking_id NUMBER(10) GENERATED ALWAYS AS IDENTITY,
    hotel_id NUMBER(10),
    country_id NUMBER(10),
    meal_id NUMBER(10),
    reserved_room_type_id NUMBER(10),
    assigned_room_type_id NUMBER(10),
    segment_id NUMBER(10),
    channel_id NUMBER(10),
    agent_id NUMBER(10),
    company_id NUMBER(10),
    is_canceled NUMBER(1),
    lead_time NUMBER(10),
    arrival_date_year NUMBER(4),
    arrival_date_month VARCHAR2(20),
    arrival_date_week_number NUMBER(2),
    arrival_date_day_of_month NUMBER(2),
    stays_in_weekend_nights NUMBER(5),
    stays_in_week_nights NUMBER(5),
    adults NUMBER(5),
    children NUMBER(5,2),
    babies NUMBER(5),
    is_repeated_guest NUMBER(1),
    previous_cancellations NUMBER(5),
    previous_bookings_not_canceled NUMBER(5),
    booking_changes NUMBER(5),
    deposit_type VARCHAR2(30),
    days_in_waiting_list NUMBER(5),
    customer_type VARCHAR2(50),
    adr NUMBER(10,2),
    required_car_parking_spaces NUMBER(5),
    total_of_special_requests NUMBER(5),
    reservation_status VARCHAR2(30),
    reservation_status_date DATE
) TABLESPACE hotel_data;

-- 10. BOOKING SPECIAL REQUEST TABLE
CREATE TABLE BOOKING_SPECIAL_REQUEST (
    request_id NUMBER(10) GENERATED ALWAYS AS IDENTITY,
    booking_id NUMBER(10) NOT NULL,
    request_description VARCHAR2(255) NOT NULL
)
TABLESPACE HOTEL_DATA;
