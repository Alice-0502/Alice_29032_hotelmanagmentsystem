-- =====================================================
-- PHASE VI: SQL TRACE PERFORMANCE QUERIES
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- =====================================================

-- TRANSACTION 1: Individual Booking Lookup

SELECT BOOKING_ID, HOTEL_ID, ADR
FROM ALICE_ADMIN.BOOKING
WHERE BOOKING_ID = 63832;


-- TRANSACTION 2: Hotel Booking Summary

SELECT HOTEL_ID,
       COUNT(*) AS TOTAL_BOOKINGS,
       ROUND(AVG(ADR), 2) AS AVERAGE_ADR
FROM ALICE_ADMIN.BOOKING
GROUP BY HOTEL_ID
ORDER BY HOTEL_ID;
