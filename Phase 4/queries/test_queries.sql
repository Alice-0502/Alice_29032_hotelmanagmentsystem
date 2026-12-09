
-- PHASE IV: TEST QUERIES
-- Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032

-- 1. Display all hotels
SELECT * FROM HOTEL;

-- 2. Display total bookings per hotel
SELECT
    h.hotel_name,
    COUNT(b.booking_id) AS total_bookings
FROM HOTEL h
JOIN BOOKING b
    ON h.hotel_id = b.hotel_id
GROUP BY h.hotel_name;

-- 3. Display canceled and confirmed bookings
SELECT
    is_canceled,
    COUNT(*) AS total_bookings
FROM BOOKING
GROUP BY is_canceled;

-- 4. Calculate average ADR per hotel
SELECT
    h.hotel_name,
    ROUND(AVG(b.adr), 2) AS average_adr
FROM BOOKING b
JOIN HOTEL h
    ON b.hotel_id = h.hotel_id
GROUP BY h.hotel_name;

-- 5. Find bookings with special requests
SELECT
    booking_id,
    total_of_special_requests
FROM BOOKING
WHERE total_of_special_requests > 0
ORDER BY total_of_special_requests DESC;

-- 6. Find the five countries with the most bookings
SELECT
    c.country_code,
    COUNT(*) AS total_bookings
FROM BOOKING b
JOIN COUNTRY c
    ON b.country_id = c.country_id
GROUP BY c.country_code
ORDER BY total_bookings DESC
FETCH FIRST 5 ROWS ONLY;

-- 7. Display bookings by customer type
SELECT
    customer_type,
    COUNT(*) AS total_bookings
FROM BOOKING
GROUP BY customer_type
ORDER BY total_bookings DESC;

-- 8. Use the booking details view
SELECT *
FROM VW_BOOKING_DETAILS
FETCH FIRST 10 ROWS ONLY;

-- 9. Use the booking summary view
SELECT *
FROM VW_BOOKING_SUMMARY;

-- 10. Use the protected active bookings view
SELECT *
FROM VW_ACTIVE_BOOKINGS
FETCH FIRST 10 ROWS ONLY;

