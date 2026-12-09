
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

PROMPT =====================================
PROMPT TEST 1: TOTAL STAY NIGHTS
PROMPT =====================================

SELECT fn_total_stay_nights(63832) AS total_nights
FROM DUAL;

PROMPT =====================================
PROMPT TEST 2: BOOKING TOTAL AMOUNT
PROMPT =====================================

SELECT fn_booking_total_amount(63832) AS total_amount
FROM DUAL;

PROMPT =====================================
PROMPT TEST 3: HOTEL BOOKING COUNT
PROMPT =====================================

SELECT fn_hotel_booking_count(21) AS total_bookings
FROM DUAL;

PROMPT =====================================
PROMPT TEST 4: BOOKING EXISTS
PROMPT =====================================

SELECT fn_booking_exists(63832) AS booking_exists
FROM DUAL;

PROMPT =====================================
PROMPT FUNCTION TESTS COMPLETED
PROMPT =====================================
