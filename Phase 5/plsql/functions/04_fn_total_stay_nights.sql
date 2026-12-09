
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE FUNCTION fn_total_stay_nights (
    p_booking_id IN BOOKING.booking_id%TYPE
)
RETURN NUMBER
IS
    v_total_nights NUMBER;
    ex_booking_not_found EXCEPTION;
BEGIN
    SELECT NVL(stays_in_weekend_nights, 0)
           + NVL(stays_in_week_nights, 0)
    INTO v_total_nights
    FROM BOOKING
    WHERE booking_id = p_booking_id;

    RETURN v_total_nights;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20009,
            'Booking does not exist.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20010,
            'Unable to calculate stay nights: ' || SQLERRM
        );
END;
/

SHOW ERRORS;

