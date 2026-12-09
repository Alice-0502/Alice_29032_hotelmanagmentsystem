
-- PHASE IV: CONSTRAINT TESTS
-- Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032

-- 1. NOT NULL constraint test
-- Expected: ORA-01400
INSERT INTO HOTEL (hotel_name) VALUES (NULL);

-- 2. UNIQUE constraint test
-- Expected: ORA-00001
INSERT INTO HOTEL (hotel_name) VALUES ('City Hotel');

-- 3. FOREIGN KEY constraint test
-- Expected: ORA-02291
INSERT INTO BOOKING (hotel_id) VALUES (999999);

-- 4. CHECK constraint: invalid cancellation value
-- Expected: ORA-02290
INSERT INTO BOOKING (is_canceled) VALUES (5);

-- 5. CHECK constraint: negative adults
-- Expected: ORA-02290
INSERT INTO BOOKING (adults) VALUES (-2);

-- 6. CHECK constraint: invalid arrival week
-- Expected: ORA-02290
INSERT INTO BOOKING (arrival_date_week_number) VALUES (60);

