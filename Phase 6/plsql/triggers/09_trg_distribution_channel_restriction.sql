-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE TRIGGER trg_market_segment_before
BEFORE INSERT OR UPDATE OR DELETE ON MARKET_SEGMENT
BEGIN
    IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'YES' THEN-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE TRIGGER trg_distribution_channel_before
BEFORE INSERT OR UPDATE OR DELETE ON DISTRIBUTION_CHANNEL
BEGIN
    IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'YES' THEN
        IF INSERTING THEN
            pr_log_audit('DISTRIBUTION_CHANNEL','INSERT','DENIED','Restricted day.');
        ELSIF UPDATING THEN
            pr_log_audit('DISTRIBUTION_CHANNEL','UPDATE','DENIED','Restricted day.');
        ELSIF DELETING THEN
            pr_log_audit('DISTRIBUTION_CHANNEL','DELETE','DENIED','Restricted day.');
        END IF;

        RAISE_APPLICATION_ERROR(
            -20052,
            'Operation denied: changes are not allowed on weekdays or public holidays.'
        );
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_distribution_channel_after
AFTER INSERT OR UPDATE OR DELETE ON DISTRIBUTION_CHANNEL
BEGIN
    IF INSERTING THEN
        pr_log_audit('DISTRIBUTION_CHANNEL','INSERT','ALLOWED','Operation completed successfully.');
    ELSIF UPDATING THEN
        pr_log_audit('DISTRIBUTION_CHANNEL','UPDATE','ALLOWED','Operation completed successfully.');
    ELSIF DELETING THEN
        pr_log_audit('DISTRIBUTION_CHANNEL','DELETE','ALLOWED','Operation completed successfully.');
    END IF;
END;
/
        IF INSERTING THEN
            pr_log_audit('MARKET_SEGMENT','INSERT','DENIED','Restricted day.');
        ELSIF UPDATING THEN
            pr_log_audit('MARKET_SEGMENT','UPDATE','DENIED','Restricted day.');
        ELSIF DELETING THEN
            pr_log_audit('MARKET_SEGMENT','DELETE','DENIED','Restricted day.');
        END IF;

        RAISE_APPLICATION_ERROR(
            -20053,
            'Operation denied: changes are not allowed on weekdays or public holidays.'
        );
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_market_segment_after
AFTER INSERT OR UPDATE OR DELETE ON MARKET_SEGMENT
BEGIN
    IF INSERTING THEN
        pr_log_audit('MARKET_SEGMENT','INSERT','ALLOWED','Operation completed successfully.');
    ELSIF UPDATING THEN
        pr_log_audit('MARKET_SEGMENT','UPDATE','ALLOWED','Operation completed successfully.');
    ELSIF DELETING THEN
        pr_log_audit('MARKET_SEGMENT','DELETE','ALLOWED','Operation completed successfully.');
    END IF;
END;
/
