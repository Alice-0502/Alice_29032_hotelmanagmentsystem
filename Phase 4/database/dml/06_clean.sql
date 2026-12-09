
-- HOTEL MANAGEMENT SYSTEM
-- PHASE IV: DATA CLEANING
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A


UPDATE HOTEL_BOOKINGS_STAGING
SET
    hotel = TRIM(hotel),
    is_canceled = TRIM(is_canceled),
    lead_time = TRIM(lead_time),
    arrival_date_year = TRIM(arrival_date_year),
    arrival_date_month = TRIM(arrival_date_month),
    arrival_date_week_number = TRIM(arrival_date_week_number),
    arrival_date_day_of_month = TRIM(arrival_date_day_of_month),
    stays_in_weekend_nights = TRIM(stays_in_weekend_nights),
    stays_in_week_nights = TRIM(stays_in_week_nights),
    adults = TRIM(adults),
    children = TRIM(children),
    babies = TRIM(babies),
    meal = TRIM(meal),
    country = TRIM(country),
    market_segment = TRIM(market_segment),
    distribution_channel = TRIM(distribution_channel),
    is_repeated_guest = TRIM(is_repeated_guest),
    previous_cancellations = TRIM(previous_cancellations),
    previous_bookings_not_canceled = TRIM(previous_bookings_not_canceled),
    reserved_room_type = TRIM(reserved_room_type),
    assigned_room_type = TRIM(assigned_room_type),
    booking_changes = TRIM(booking_changes),
    deposit_type = TRIM(deposit_type),
    agent = TRIM(agent),
    company = TRIM(company),
    days_in_waiting_list = TRIM(days_in_waiting_list),
    customer_type = TRIM(customer_type),
    adr = TRIM(adr),
    required_car_parking_spaces = TRIM(required_car_parking_spaces),
    total_of_special_requests = TRIM(total_of_special_requests),
    reservation_status = TRIM(reservation_status),
    reservation_status_date = TRIM(reservation_status_date);

COMMIT;

-- Verify staging row count after cleaning.
SELECT COUNT(*) AS records_after_cleaning
FROM HOTEL_BOOKINGS_STAGING;

-- REMOVE EXACT DUPLICATE RECORDS

DELETE FROM HOTEL_BOOKINGS_STAGING
WHERE ROWID IN (
    SELECT record_id
    FROM (
        SELECT
            ROWID AS record_id,
            ROW_NUMBER() OVER (
                PARTITION BY
                    hotel, is_canceled, lead_time,
                    arrival_date_year, arrival_date_month,
                    arrival_date_week_number, arrival_date_day_of_month,
                    stays_in_weekend_nights, stays_in_week_nights,
                    adults, children, babies, meal, country,
                    market_segment, distribution_channel,
                    is_repeated_guest, previous_cancellations,
                    previous_bookings_not_canceled,
                    reserved_room_type, assigned_room_type,
                    booking_changes, deposit_type, agent, company,
                    days_in_waiting_list, customer_type, adr,
                    required_car_parking_spaces,
                    total_of_special_requests,
                    reservation_status, reservation_status_date
                ORDER BY ROWID
            ) AS row_num
        FROM HOTEL_BOOKINGS_STAGING
    )
    WHERE row_num > 1
);

COMMIT;

-- VERIFY RECORDS AFTER DUPLICATE REMOVAL

SELECT COUNT(*) AS records_after_deduplication
FROM HOTEL_BOOKINGS_STAGING;
