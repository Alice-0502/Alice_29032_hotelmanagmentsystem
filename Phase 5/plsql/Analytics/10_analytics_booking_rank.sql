
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

-- Business Question:
-- Which bookings have the highest ADR in each hotel?

SELECT
    hotel_id,
    booking_id,
    adr,
    RANK() OVER (
        PARTITION BY hotel_id
        ORDER BY adr DESC
    ) AS adr_rank
FROM BOOKING
WHERE adr IS NOT NULL
FETCH FIRST 20 ROWS ONLY;
