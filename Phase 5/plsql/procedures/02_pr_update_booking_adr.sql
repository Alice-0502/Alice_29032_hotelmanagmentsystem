
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE PROCEDURE pr_update_booking_adr (
    p_booking_id IN BOOKING.booking_id%TYPE,
    p_new_adr IN BOOKING.adr%TYPE
)
IS
    ex_booking_not_found EXCEPTION;
    ex_invalid_adr EXCEPTION;
BEGIN
    IF p_new_adr IS NULL OR p_new_adr < 0 THEN
        RAISE ex_invalid_adr;
    END IF;

    UPDATE BOOKING
    SET adr = p_new_adr
    WHERE booking_id = p_booking_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE ex_booking_not_found;
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        'ADR updated successfully for booking ' || p_booking_id
    );

EXCEPTION
    WHEN ex_booking_not_found THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'Booking does not exist.'
        );

    WHEN ex_invalid_adr THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'ADR must be zero or greater.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'Unable to update booking ADR: ' || SQLERRM
        );
END;
/

SHOW ERRORS;
