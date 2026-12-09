
-- PHASE IV: DATA VALIDATION
-- Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032

-- 1. Compare staging and final booking counts
SELECT 'STAGING' AS table_name, COUNT(*) AS total_records
FROM HOTEL_BOOKINGS_STAGING
UNION ALL
SELECT 'BOOKING', COUNT(*)
FROM BOOKING;

-- 2. Check total bookings
SELECT COUNT(*) AS total_bookings
FROM BOOKING;

-- 3. Check orphan hotel references
SELECT COUNT(*) AS orphan_hotels
FROM BOOKING b
WHERE NOT EXISTS (
    SELECT 1 FROM HOTEL h
    WHERE h.hotel_id = b.hotel_id
);

-- 4. Check orphan country references
SELECT COUNT(*) AS orphan_countries
FROM BOOKING b
WHERE NOT EXISTS (
    SELECT 1 FROM COUNTRY c
    WHERE c.country_id = b.country_id
);

-- 5. Check orphan meal references
SELECT COUNT(*) AS orphan_meals
FROM BOOKING b
WHERE NOT EXISTS (
    SELECT 1 FROM MEAL m
    WHERE m.meal_id = b.meal_id
);

-- 6. Check orphan room type references
SELECT COUNT(*) AS orphan_reserved_rooms
FROM BOOKING b
WHERE NOT EXISTS (
    SELECT 1 FROM ROOM_TYPE r
    WHERE r.room_type_id = b.reserved_room_type_id
);

SELECT COUNT(*) AS orphan_assigned_rooms
FROM BOOKING b
WHERE NOT EXISTS (
    SELECT 1 FROM ROOM_TYPE r
    WHERE r.room_type_id = b.assigned_room_type_id
);

-- 7. Verify all table constraints
SELECT constraint_type, status, validated, COUNT(*) AS total
FROM DBA_CONSTRAINTS
WHERE owner = 'ALICE_ADMIN'
AND table_name IN (
    'HOTEL', 'COUNTRY', 'MEAL', 'ROOM_TYPE',
    'MARKET_SEGMENT', 'DISTRIBUTION_CHANNEL',
    'AGENT', 'COMPANY', 'BOOKING',
    'BOOKING_SPECIAL_REQUEST'
)
GROUP BY constraint_type, status, validated
ORDER BY constraint_type;

-- 8. Verify the three views
SELECT COUNT(*) AS booking_details_count
FROM VW_BOOKING_DETAILS;

SELECT * FROM VW_BOOKING_SUMMARY;

SELECT COUNT(*) AS active_bookings_count
FROM VW_ACTIVE_BOOKINGS;

-- 9. Booking statistics
SELECT
    COUNT(*) AS total_bookings,
    SUM(adults) AS total_adults,
    SUM(children) AS total_children,
    SUM(babies) AS total_babies,
    ROUND(AVG(adr), 2) AS average_adr,
    SUM(total_of_special_requests) AS special_requests
FROM BOOKING;

-- 10. Verify final booking count
SELECT COUNT(*) AS final_booking_count
FROM BOOKING;

