-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE FUNCTION fn_is_restricted_day (
    p_check_date IN DATE
)
RETURN VARCHAR2
IS
    v_day VARCHAR2(3);
    v_holiday_count NUMBER;
BEGIN
    IF p_check_date IS NULL THEN
        RAISE_APPLICATION_ERROR(-20030, 'Date cannot be NULL.');
    END IF;

    v_day := TO_CHAR(
        p_check_date,
        'DY',
        'NLS_DATE_LANGUAGE=ENGLISH'
    );

    IF v_day NOT IN ('SAT', 'SUN') THEN
        RETURN 'YES';
    END IF;

    SELECT COUNT(*)
    INTO v_holiday_count
    FROM HOLIDAYS
    WHERE TRUNC(HOLIDAY_DATE) = TRUNC(p_check_date);

    IF v_holiday_count > 0 THEN
        RETURN 'YES';
    END IF;

    RETURN 'NO';

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20031,
            'Error checking restricted date: ' || SQLERRM
        );
END;
/
