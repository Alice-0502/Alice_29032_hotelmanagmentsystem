
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

SET SERVEROUTPUT ON;

PROMPT =====================================
PROMPT TEST 1: INVALID BOOKING ID - CANCEL
PROMPT =====================================

EXEC pr_cancel_booking(-1);

PROMPT =====================================
PROMPT TEST 2: NEGATIVE ADR
PROMPT =====================================

EXEC pr_update_booking_adr(65679, -50);

PROMPT =====================================
PROMPT TEST 3: INVALID BOOKING ID - SPECIAL REQUEST
PROMPT =====================================

EXEC pr_add_special_request(-1, 'Late check-in');

PROMPT =====================================
PROMPT TEST 4: EMPTY SPECIAL REQUEST
PROMPT =====================================

EXEC pr_add_special_request(63832, '   ');

PROMPT =====================================
PROMPT INVALID INPUT TESTS COMPLETED
PROMPT =====================================
