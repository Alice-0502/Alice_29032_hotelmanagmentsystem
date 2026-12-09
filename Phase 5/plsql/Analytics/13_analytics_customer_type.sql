
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

-- Business Question:
-- How are bookings distributed across customer types?

SELECT
    customer_type,
    booking_id,
    COUNT(*) OVER (
        PARTITION BY customer_type
    ) AS customer_type_bookings
FROM BOOKING
ORDER BY customer_type, booking_id
FETCH FIRST 20 ROWS ONLY;
