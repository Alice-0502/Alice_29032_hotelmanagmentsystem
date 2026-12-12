CREATE OR REPLACE PROCEDURE pr_safe_booking_search (
    p_booking_id IN VARCHAR2
)
IS
    v_count NUMBER;
BEGIN
    EXECUTE IMMEDIATE
        'SELECT COUNT(*) FROM BOOKING WHERE BOOKING_ID = :id'
    INTO v_count
    USING p_booking_id;

    DBMS_OUTPUT.PUT_LINE('Matching bookings: ' || v_count);
END;
/
