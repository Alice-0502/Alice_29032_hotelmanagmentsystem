-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

-- SIMPLE BEFORE STATEMENT TRIGGER
CREATE OR REPLACE TRIGGER trg_agent_before
BEFORE INSERT OR UPDATE OR DELETE ON AGENT
BEGIN
    IF fn_is_restricted_day(TRUNC(SYSDATE)) = 'YES' THEN

        IF INSERTING THEN
            pr_log_audit('AGENT', 'INSERT', 'DENIED',
                         'Operation blocked on a restricted day.');
        ELSIF UPDATING THEN
            pr_log_audit('AGENT', 'UPDATE', 'DENIED',
                         'Operation blocked on a restricted day.');
        ELSIF DELETING THEN
            pr_log_audit('AGENT', 'DELETE', 'DENIED',
                         'Operation blocked on a restricted day.');
        END IF;

        RAISE_APPLICATION_ERROR(
            -20049,
            'Operation denied: changes are not allowed on weekdays or public holidays.'
        );
    END IF;
END;
/

-- SIMPLE AFTER STATEMENT TRIGGER
CREATE OR REPLACE TRIGGER trg_agent_after
AFTER INSERT OR UPDATE OR DELETE ON AGENT
BEGIN
    IF INSERTING THEN
        pr_log_audit('AGENT', 'INSERT', 'ALLOWED',
                     'Operation completed successfully.');
    ELSIF UPDATING THEN
        pr_log_audit('AGENT', 'UPDATE', 'ALLOWED',
                     'Operation completed successfully.');
    ELSIF DELETING THEN
        pr_log_audit('AGENT', 'DELETE', 'ALLOWED',
                     'Operation completed successfully.');
    END IF;
END;
/
