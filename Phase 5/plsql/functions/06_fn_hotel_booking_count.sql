
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE FUNCTION fn_hotel_booking_count (
    p_hotel_id IN HOTEL.hotel_id%TYPE
)
RETURN NUMBER
IS
    v_booking_count NUMBER;
    v_hotel_exists NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_hotel_exists
    FROM HOTEL
    WHERE hotel_id = p_hotel_id;

    IF v_hotel_exists = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20013,
            'Hotel does not exist.'
        );
    END IF;

    SELECT COUNT(*)
    INTO v_booking_count
    FROM BOOKING
    WHERE hotel_id = p_hotel_id;

    RETURN v_booking_count;

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20013 THEN
            RAISE;
        END IF;

        RAISE_APPLICATION_ERROR(
            -20014,
            'Unable to count hotel bookings: ' || SQLERRM
        );
END;
/

SHOW ERRORS;
