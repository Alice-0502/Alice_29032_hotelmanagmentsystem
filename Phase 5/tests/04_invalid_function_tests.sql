-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

PROMPT =====================================
PROMPT TEST 1: INVALID STAY NIGHTS
PROMPT =====================================

SELECT fn_total_stay_nights(-1)
FROM DUAL;

PROMPT =====================================
PROMPT TEST 2: INVALID BOOKING AMOUNT
PROMPT =====================================

SELECT fn_booking_total_amount(-1)
FROM DUAL;

PROMPT =====================================
PROMPT TEST 3: INVALID HOTEL ID
PROMPT =====================================

SELECT fn_hotel_booking_count(-1)
FROM DUAL;

PROMPT =====================================
PROMPT TEST 4: NON-EXISTING BOOKING
PROMPT =====================================

SELECT fn_booking_exists(-1) AS booking_exists
FROM DUAL;
