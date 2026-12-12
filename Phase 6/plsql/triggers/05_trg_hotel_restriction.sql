-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE TRIGGER trg_hotel_before
BEFORE INSERT OR UPDATE OR DELETE ON HOTEL
BEGIN
    IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'YES' THEN
        IF INSERTING THEN
            pr_log_audit('HOTEL','INSERT','DENIED','Restricted day.');
        ELSIF UPDATING THEN
            pr_log_audit('HOTEL','UPDATE','DENIED','Restricted day.');
        ELSIF DELETING THEN
            pr_log_audit('HOTEL','DELETE','DENIED','Restricted day.');
        END IF;

        RAISE_APPLICATION_ERROR(
            -20042,
            'Operation denied: changes are not allowed on weekdays or public holidays.'
        );
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_hotel_after
AFTER INSERT OR UPDATE OR DELETE ON HOTEL
BEGIN
    IF INSERTING THEN
        pr_log_audit('HOTEL','INSERT','ALLOWED','Operation completed successfully.');
    ELSIF UPDATING THEN
        pr_log_audit('HOTEL','UPDATE','ALLOWED','Operation completed successfully.');
    ELSIF DELETING THEN
        pr_log_audit('HOTEL','DELETE','ALLOWED','Operation completed successfully.');
    END IF;
END;
/
