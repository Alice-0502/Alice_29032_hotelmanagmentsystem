-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

PROMPT =====================================
PROMPT TEST 1: VALID HOTEL ID
PROMPT =====================================

EXEC PKG_BOOKING_MANAGEMENT.pr_show_hotel_booking_sample(21);

PROMPT =====================================
PROMPT TEST 2: INVALID HOTEL ID
PROMPT =====================================

EXEC PKG_BOOKING_MANAGEMENT.pr_show_hotel_booking_sample(-1);

PROMPT =====================================
PROMPT PACKAGE TESTS COMPLETED
PROMPT =====================================
