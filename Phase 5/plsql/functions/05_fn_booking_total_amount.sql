
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE FUNCTION fn_booking_total_amount (
    p_booking_id IN BOOKING.booking_id%TYPE
)
RETURN NUMBER
IS
    v_total_amount NUMBER(12,2);
BEGIN
    SELECT NVL(adr, 0) *
           (NVL(stays_in_weekend_nights, 0)
            + NVL(stays_in_week_nights, 0))
    INTO v_total_amount
    FROM BOOKING
    WHERE booking_id = p_booking_id;

    RETURN v_total_amount;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'Booking does not exist.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'Unable to calculate booking amount: ' || SQLERRM
        );
END;
/

SHOW ERRORS;
