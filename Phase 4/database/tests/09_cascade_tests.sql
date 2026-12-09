
-- PHASE IV: DELETE RULE TESTS
-- Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032

-- 1. ON DELETE CASCADE TEST
-- A child special request is automatically deleted
-- when its parent booking is deleted.

-- Test booking and special request were created
-- and verified in Oracle.
-- Booking ID used: 148582

DELETE FROM BOOKING
WHERE booking_id = 148582;

-- Expected: child record count becomes 0.
SELECT COUNT(*) AS remaining_requests
FROM BOOKING_SPECIAL_REQUEST
WHERE booking_id = 148582;


-- 2. ON DELETE SET NULL TEST
-- Deleting an agent sets the related booking's
-- agent_id to NULL.

-- Test booking ID: 148583
-- Test agent ID: 341

DELETE FROM AGENT
WHERE agent_id = 341;

SELECT booking_id, agent_id
FROM BOOKING
WHERE booking_id = 148583;


-- 3. ON DELETE NO ACTION TEST
-- Deleting a hotel with existing bookings
-- is rejected because child records exist.
-- Expected: ORA-02292

DELETE FROM HOTEL
WHERE hotel_id = 21;

