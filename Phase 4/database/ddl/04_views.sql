-- HOTEL MANAGEMENT SYSTEM
-- PHASE IV: VIEWS
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A

-- VIEW 1: BOOKING REPORTING VIEW
-- Combines booking information with related lookup tables.

CREATE OR REPLACE VIEW vw_booking_details AS
SELECT
    b.booking_id,
    h.hotel_name,
    c.country_code,
    m.meal_code,
    rr.room_type_code AS reserved_room_type,
    ar.room_type_code AS assigned_room_type,
    ms.segment_name,
    dc.channel_name,
    b.arrival_date_year,
    b.arrival_date_month,
    b.adults,
    b.children,
    b.adr,
    b.is_canceled,
    b.reservation_status
FROM BOOKING b
LEFT JOIN HOTEL h ON b.hotel_id = h.hotel_id
LEFT JOIN COUNTRY c ON b.country_id = c.country_id
LEFT JOIN MEAL m ON b.meal_id = m.meal_id
LEFT JOIN ROOM_TYPE rr ON b.reserved_room_type_id = rr.room_type_id
LEFT JOIN ROOM_TYPE ar ON b.assigned_room_type_id = ar.room_type_id
LEFT JOIN MARKET_SEGMENT ms ON b.segment_id = ms.segment_id
LEFT JOIN DISTRIBUTION_CHANNEL dc ON b.channel_id = dc.channel_id;


-- VIEW 2: BOOKING SUMMARY VIEW
-- Shows total bookings and cancellations per hotel.

CREATE OR REPLACE VIEW vw_booking_summary AS
SELECT
    h.hotel_name,
    COUNT(b.booking_id) AS total_bookings,
    SUM(CASE WHEN b.is_canceled = 1 THEN 1 ELSE 0 END)
        AS canceled_bookings,
    SUM(CASE WHEN b.is_canceled = 0 THEN 1 ELSE 0 END)
        AS confirmed_bookings
FROM HOTEL h
LEFT JOIN BOOKING b ON h.hotel_id = b.hotel_id
GROUP BY h.hotel_name;


-- VIEW 3: ACTIVE BOOKINGS READ-ONLY VIEW
-- Displays active bookings without allowing changes through the view.

CREATE OR REPLACE VIEW vw_active_bookings AS
SELECT
    booking_id,
    hotel_id,
    arrival_date_year,
    arrival_date_month,
    adults,
    children,
    adr,
    reservation_status
FROM BOOKING
WHERE is_canceled = 0
WITH READ ONLY;
