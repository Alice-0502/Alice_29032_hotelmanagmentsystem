/*
Project: Hotel Management System
Student Name: UMUTONI HIGIRO Alice
Student ID: 29032
Group: A
Course: INSY 8311 - Database Development with PL/SQL
Phase: III - Database (PDB) Creation
Description: Enables ARCHIVELOG mode for the Oracle CDB.
*/

-- Connect as SYSDBA
-- Archive logging is configured at CDB level,
-- not separately for individual PDBs.
-- It affects all PDBs inside the CDB.

-- Check current archive mode
ARCHIVE LOG LIST;

-- Shut down the database
SHUTDOWN IMMEDIATE;

-- Start database in MOUNT mode
STARTUP MOUNT;

-- Enable archive logging
ALTER DATABASE ARCHIVELOG;

-- Open the database
ALTER DATABASE OPEN;

-- Verify archive logging
ARCHIVE LOG LIST;

SELECT name, open_mode, log_mode
FROM v$database;
