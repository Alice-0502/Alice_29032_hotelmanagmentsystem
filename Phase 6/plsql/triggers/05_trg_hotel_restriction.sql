-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE TRIGGER trg_hotel_restriction
FOR INSERT OR UPDATE OR DELETE ON HOTEL
COMPOUND TRIGGER

    v_operation VARCHAR2(20);

    BEFORE STATEMENT IS
    BEGIN
        IF INSERTING THEN
            v_operation := 'INSERT';
        ELSIF UPDATING THEN
            v_operation := 'UPDATE';
        ELSIF DELETING THEN
            v_operation := 'DELETE';
        END IF;

        IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'YES' THEN
            pr_log_audit(
                'HOTEL',
                v_operation,
                'DENIED',
                'Operation blocked because today is a restricted day.'
            );

            RAISE_APPLICATION_ERROR(
                -20042,
                'Operation denied: changes to HOTEL are not allowed on restricted days.'
            );
        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        pr_log_audit(
            'HOTEL',
            v_operation,
            'ALLOWED',
            'Operation completed successfully.'
        );
    END AFTER STATEMENT;

END trg_hotel_restriction;
/
