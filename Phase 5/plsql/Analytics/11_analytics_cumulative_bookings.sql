
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

-- Business Question:
-- How do bookings accumulate over time for each hotel?

SELECT
    hotel_id,
    booking_id,
    arrival_date_year,
    arrival_date_month,
    arrival_date_day_of_month,
    COUNT(*) OVER (
        PARTITION BY hotel_id
        ORDER BY
            arrival_date_year,
            TO_DATE(
                arrival_date_month,
                'MONTH',
                'NLS_DATE_LANGUAGE=English'
            ),
            arrival_date_day_of_month,
            booking_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_bookings
FROM BOOKING
ORDER BY
    hotel_id,
    arrival_date_year,
    TO_DATE(
        arrival_date_month,
        'MONTH',
        'NLS_DATE_LANGUAGE=English'
    ),
    arrival_date_day_of_month,
    booking_id
FETCH FIRST 20 ROWS ONLY;
