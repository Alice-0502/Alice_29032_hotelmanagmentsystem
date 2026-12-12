-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

-- SIMPLE TRIGGER: Blocks restricted-day operations
CREATE OR REPLACE TRIGGER trg_room_type_before
BEFORE INSERT OR UPDATE OR DELETE ON ROOM_TYPE
BEGIN
    IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'YES' THEN

        IF INSERTING THEN
            pr_log_audit(
                'ROOM_TYPE', 'INSERT', 'DENIED',
                'Operation blocked on a restricted day.'
            );
        ELSIF UPDATING THEN
            pr_log_audit(
                'ROOM_TYPE', 'UPDATE', 'DENIED',
                'Operation blocked on a restricted day.'
            );
        ELSIF DELETING THEN
            pr_log_audit(
                'ROOM_TYPE', 'DELETE', 'DENIED',
                'Operation blocked on a restricted day.'
            );
        END IF;

        RAISE_APPLICATION_ERROR(
            -20048,
            'Operation denied: changes are not allowed on weekdays or public holidays.'
        );
    END IF;
END;
/

-- SIMPLE TRIGGER: Records successful operations
CREATE OR REPLACE TRIGGER trg_room_type_after
AFTER INSERT OR UPDATE OR DELETE ON ROOM_TYPE
BEGIN
    IF INSERTING THEN
        pr_log_audit(
            'ROOM_TYPE', 'INSERT', 'ALLOWED',
            'Operation completed successfully.'
        );
    ELSIF UPDATING THEN
        pr_log_audit(
            'ROOM_TYPE', 'UPDATE', 'ALLOWED',
            'Operation completed successfully.'
        );
    ELSIF DELETING THEN
        pr_log_audit(
            'ROOM_TYPE', 'DELETE', 'ALLOWED',
            'Operation completed successfully.'
        );
    END IF;
END;
/
