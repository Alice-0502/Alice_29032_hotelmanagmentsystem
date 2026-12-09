-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE FUNCTION fn_booking_exists (
    p_booking_id IN BOOKING.booking_id%TYPE
)
RETURN VARCHAR2
IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM BOOKING
    WHERE booking_id = p_booking_id;

    IF v_count > 0 THEN
        RETURN 'YES';
    ELSE
        RETURN 'NO';
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20015,
            'Unable to check booking: ' || SQLERRM
        );
END;
/
SHOW ERRORS;
