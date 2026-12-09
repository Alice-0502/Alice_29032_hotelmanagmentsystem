-- HOTEL MANAGEMENT SYSTEM
-- PHASE IV: STAGING TABLE
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A

CREATE TABLE HOTEL_BOOKINGS_STAGING (
    hotel VARCHAR2(100),
    is_canceled VARCHAR2(50),
    lead_time VARCHAR2(50),
    arrival_date_year VARCHAR2(50),
    arrival_date_month VARCHAR2(50),
    arrival_date_week_number VARCHAR2(50),
    arrival_date_day_of_month VARCHAR2(50),
    stays_in_weekend_nights VARCHAR2(50),
    stays_in_week_nights VARCHAR2(50),
    adults VARCHAR2(50),
    children VARCHAR2(50),
    babies VARCHAR2(50),
    meal VARCHAR2(100),
    country VARCHAR2(100),
    market_segment VARCHAR2(100),
    distribution_channel VARCHAR2(100),
    is_repeated_guest VARCHAR2(50),
    previous_cancellations VARCHAR2(50),
    previous_bookings_not_canceled VARCHAR2(50),
    reserved_room_type VARCHAR2(50),
    assigned_room_type VARCHAR2(50),
    booking_changes VARCHAR2(50),
    deposit_type VARCHAR2(100),
    agent VARCHAR2(50),
    company VARCHAR2(50),
    days_in_waiting_list VARCHAR2(50),
    customer_type VARCHAR2(100),
    adr VARCHAR2(50),
    required_car_parking_spaces VARCHAR2(50),
    total_of_special_requests VARCHAR2(50),
    reservation_status VARCHAR2(100),
    reservation_status_date VARCHAR2(50)
)
TABLESPACE HOTEL_DATA;
