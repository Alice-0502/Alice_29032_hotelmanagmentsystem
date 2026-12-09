
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

SET SERVEROUTPUT ON;

-- TEST 1: Cancel booking and rollback
SAVEPOINT before_cancel_test;

EXEC pr_cancel_booking(65865);

SELECT booking_id, is_canceled, reservation_status
FROM BOOKING
WHERE booking_id = 65865;

ROLLBACK TO before_cancel_test;

-- Verify original values are restored
SELECT booking_id, is_canceled, reservation_status
FROM BOOKING
WHERE booking_id = 65865;


-- TEST 2: Update ADR and rollback
SAVEPOINT before_adr_test;

EXEC pr_update_booking_adr(65679, 100);

SELECT booking_id, adr
FROM BOOKING
WHERE booking_id = 65679;

ROLLBACK TO before_adr_test;

-- Verify original ADR is restored
SELECT booking_id, adr
FROM BOOKING
WHERE booking_id = 65679;


-- TEST 3: Add special request and rollback
SAVEPOINT before_request_test;

EXEC pr_add_special_request(
    63832,
    'Late check-in requested'
);

SELECT booking_id, request_description
FROM BOOKING_SPECIAL_REQUEST
WHERE booking_id = 63832
AND request_description = 'Late check-in requested';

ROLLBACK TO before_request_test;

-- Verify inserted request is removed
SELECT booking_id, request_description
FROM BOOKING_SPECIAL_REQUEST
WHERE booking_id = 63832
AND request_description = 'Late check-in requested';
