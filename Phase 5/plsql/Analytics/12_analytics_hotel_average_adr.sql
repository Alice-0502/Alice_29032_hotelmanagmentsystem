
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

-- Business Question:
-- How does each booking's ADR compare with its hotel's average ADR?

SELECT
    hotel_id,
    booking_id,
    adr,
    ROUND(
        AVG(adr) OVER (
            PARTITION BY hotel_id
        ), 2
    ) AS hotel_average_adr,
    ROUND(
        adr - AVG(adr) OVER (
            PARTITION BY hotel_id
        ), 2
    ) AS difference_from_average
FROM BOOKING
WHERE adr IS NOT NULL
ORDER BY hotel_id, booking_id
FETCH FIRST 20 ROWS ONLY;
