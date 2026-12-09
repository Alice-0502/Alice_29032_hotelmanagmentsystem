
-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE PROCEDURE pr_add_special_request (
    p_booking_id IN BOOKING_SPECIAL_REQUEST.booking_id%TYPE,
    p_request_description IN BOOKING_SPECIAL_REQUEST.request_description%TYPE
)
IS
    ex_booking_not_found EXCEPTION;
    ex_invalid_request EXCEPTION;
    v_booking_count NUMBER;
BEGIN
    IF p_request_description IS NULL
       OR LENGTH(TRIM(p_request_description)) = 0 THEN
        RAISE ex_invalid_request;
    END IF;

    SELECT COUNT(*)
    INTO v_booking_count
    FROM BOOKING
    WHERE booking_id = p_booking_id;

    IF v_booking_count = 0 THEN
        RAISE ex_booking_not_found;
    END IF;

    INSERT INTO BOOKING_SPECIAL_REQUEST (
        booking_id,
        request_description
    )
    VALUES (
        p_booking_id,
        TRIM(p_request_description)
    );

    DBMS_OUTPUT.PUT_LINE(
        'Special request added successfully.'
    );

EXCEPTION
    WHEN ex_booking_not_found THEN
        RAISE_APPLICATION_ERROR(
            -20006,
            'Booking does not exist.'
        );

    WHEN ex_invalid_request THEN
        RAISE_APPLICATION_ERROR(
            -20007,
            'Request description cannot be empty.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20008,
            'Unable to add special request: ' || SQLERRM
        );
END;
/

SHOW ERRORS;
