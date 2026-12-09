-- Project: Hotel Management System
-- Student: UMUTONI HIGIRO Alice
-- Student ID: 29032
-- Group: A
-- Course: INSY 8311

CREATE OR REPLACE PACKAGE pkg_booking_management
IS
    PROCEDURE pr_show_hotel_booking_sample (
        p_hotel_id IN HOTEL.hotel_id%TYPE
    );
END pkg_booking_management;
/
SHOW ERRORS;
