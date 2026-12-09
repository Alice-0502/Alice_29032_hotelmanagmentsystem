
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE PROCEDURE pr_cancel_booking (
    p_booking_id IN BOOKING.booking_id%TYPE
)
IS
    ex_booking_not_found EXCEPTION;
BEGIN
    UPDATE BOOKING
    SET is_canceled = 1,
        reservation_status = 'Canceled',
        reservation_status_date = SYSDATE
    WHERE booking_id = p_booking_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE ex_booking_not_found;
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        'Booking ' || p_booking_id || ' canceled successfully.'
    );

EXCEPTION
    WHEN ex_booking_not_found THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Booking does not exist.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Unable to cancel booking: ' || SQLERRM
        );
END;
/
SHOW ERRORS;
