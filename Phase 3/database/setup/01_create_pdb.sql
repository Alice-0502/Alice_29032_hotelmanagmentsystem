/*
Project: Hotel Management System
Student Name: UMUTONI HIGIRO Alice
Student ID: 29032
Group: A
Course: INSY 8311 - Database Development with PL/SQL
Phase: III - Database (PDB) Creation
Description: Creates the project Pluggable Database.
*/

-- Connect as SYSDBA
-- Switch to CDB$ROOT

SHOW USER;

SHOW CON_NAME;

-- Set the default data file location
ALTER SYSTEM SET db_create_file_dest =
'C:\APP\HP\PRODUCT\21C\ORADATA\XE'
SCOPE=BOTH;

-- Create the project PDB
CREATE PLUGGABLE DATABASE a_29032_alice_hotel_db
ADMIN USER alice_admin
IDENTIFIED BY Alice;

-- Open the PDB
ALTER PLUGGABLE DATABASE a_29032_alice_hotel_db OPEN;

-- Save the PDB open state
ALTER PLUGGABLE DATABASE a_29032_alice_hotel_db SAVE STATE;

-- Verify the PDB
SHOW PDBS;
