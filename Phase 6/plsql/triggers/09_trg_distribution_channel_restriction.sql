-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE TRIGGER trg_distribution_channel_restriction
FOR INSERT OR UPDATE OR DELETE ON DISTRIBUTION_CHANNEL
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
                'DISTRIBUTION_CHANNEL',
                v_operation,
                'DENIED',
                'Operation blocked because today is a restricted day.'
            );

            RAISE_APPLICATION_ERROR(
                -20045,
                'Operation denied: INSERT, UPDATE and DELETE are not allowed on weekdays or public holidays.'
            );
        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        pr_log_audit(
            'DISTRIBUTION_CHANNEL',
            v_operation,
            'ALLOWED',
            'Operation completed successfully.'
        );
    END AFTER STATEMENT;

END trg_distribution_channel_restriction;
/
