
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE PACKAGE BODY pkg_booking_management
IS

    -- Private helper: validates the hotel ID
    PROCEDURE pr_validate_hotel (
        p_hotel_id IN HOTEL.hotel_id%TYPE
    )
    IS
        v_hotel_count NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO v_hotel_count
        FROM HOTEL
        WHERE hotel_id = p_hotel_id;

        IF v_hotel_count = 0 THEN
            RAISE_APPLICATION_ERROR(
                -20016,
                'Hotel does not exist.'
            );
        END IF;

    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20016 THEN
                RAISE;
            END IF;

            RAISE_APPLICATION_ERROR(
                -20017,
                'Hotel validation failed: ' || SQLERRM
            );
    END pr_validate_hotel;


    -- Public procedure: displays up to 10 bookings
    PROCEDURE pr_show_hotel_booking_sample (
        p_hotel_id IN HOTEL.hotel_id%TYPE
    )
    IS
        CURSOR c_hotel_bookings IS
            SELECT booking_id, adr, reservation_status
            FROM BOOKING
            WHERE hotel_id = p_hotel_id
            ORDER BY booking_id;

        TYPE t_booking_table IS
            TABLE OF c_hotel_bookings%ROWTYPE;

        v_bookings t_booking_table;
        v_error_code NUMBER;
        v_error_message VARCHAR2(4000);

    BEGIN
        -- Validate hotel before opening cursor
        pr_validate_hotel(p_hotel_id);

        OPEN c_hotel_bookings;

        FETCH c_hotel_bookings
        BULK COLLECT INTO v_bookings
        LIMIT 10;

        CLOSE c_hotel_bookings;

        IF v_bookings.COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE(
                'No bookings found for this hotel.'
            );
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                'Sample bookings for hotel ID: ' || p_hotel_id
            );

            FOR i IN 1 .. v_bookings.COUNT LOOP
                DBMS_OUTPUT.PUT_LINE(
                    'Booking ID: ' || v_bookings(i).booking_id ||
                    ', ADR: ' || v_bookings(i).adr ||
                    ', Status: ' || v_bookings(i).reservation_status
                );
            END LOOP;
        END IF;

    EXCEPTION
        WHEN OTHERS THEN
            v_error_code := SQLCODE;
            v_error_message := SQLERRM;

            IF c_hotel_bookings%ISOPEN THEN
                CLOSE c_hotel_bookings;
            END IF;

            IF v_error_code = -20016 THEN
                RAISE;
            END IF;

            RAISE_APPLICATION_ERROR(
                -20018,
                'Unable to display booking sample: ' ||
                v_error_message
            );

    END pr_show_hotel_booking_sample;

END pkg_booking_management;
/

SHOW ERRORS;
