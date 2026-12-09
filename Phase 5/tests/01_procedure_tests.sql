
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

SET SERVEROUTPUT ON;

PROMPT =====================================
PROMPT TEST 1: CANCEL BOOKING AND ROLLBACK
PROMPT =====================================

SAVEPOINT before_cancel_test;

EXEC pr_cancel_booking(65865);

SELECT booking_id, is_canceled, reservation_status
FROM BOOKING
WHERE booking_id = 65865;

ROLLBACK TO before_cancel_test;

PROMPT VERIFY ORIGINAL BOOKING VALUES

SELECT booking_id, is_canceled, reservation_status
FROM BOOKING
WHERE booking_id = 65865;


PROMPT =====================================
PROMPT TEST 2: UPDATE ADR AND ROLLBACK
PROMPT =====================================

SAVEPOINT before_adr_test;

EXEC pr_update_booking_adr(65679, 100);

SELECT booking_id, adr
FROM BOOKING
WHERE booking_id = 65679;

ROLLBACK TO before_adr_test;

PROMPT VERIFY ORIGINAL ADR

SELECT booking_id, adr
FROM BOOKING
WHERE booking_id = 65679;


PROMPT =====================================
PROMPT TEST 3: ADD SPECIAL REQUEST AND ROLLBACK
PROMPT =====================================

SAVEPOINT before_request_test;

EXEC pr_add_special_request(63832, 'Late check-in requested');

SELECT booking_id, request_description
FROM BOOKING_SPECIAL_REQUEST
WHERE booking_id = 63832
AND request_description = 'Late check-in requested';

ROLLBACK TO before_request_test;

PROMPT VERIFY REQUEST WAS REMOVED

SELECT booking_id, request_description
FROM BOOKING_SPECIAL_REQUEST
WHERE booking_id = 63832
AND request_description = 'Late check-in requested';

PROMPT =====================================
PROMPT PROCEDURE TESTS COMPLETED
PROMPT =====================================
