```sql
/*
Project: Hotel Management System
Student Name: UMUTONI HIGIRO Alice
Student ID: 29032
Group: A
Course: INSY 8311 - Database Development with PL/SQL
Phase: III - Database (PDB) Creation
Description: Creates and configures project tablespaces.
*/

-- Connect as SYSDBA
-- Switch to the project PDB

ALTER SESSION SET CONTAINER = a_29032_alice_hotel_db;

-- Create data tablespace
CREATE TABLESPACE hotel_data
DATAFILE SIZE 100M
AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

-- Create index tablespace
CREATE TABLESPACE hotel_idx
DATAFILE SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Create temporary tablespace
CREATE TEMPORARY TABLESPACE hotel_temp
TEMPFILE SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Set administrator default and temporary tablespaces
ALTER USER alice_admin
DEFAULT TABLESPACE hotel_data
TEMPORARY TABLESPACE hotel_temp;

-- Grant unlimited quota on data tablespace
ALTER USER alice_admin QUOTA UNLIMITED ON hotel_data;

-- Grant unlimited quota on index tablespace
ALTER USER alice_admin QUOTA UNLIMITED ON hotel_idx;

-- Verify tablespaces
SELECT tablespace_name, contents, status
FROM dba_tablespaces
WHERE tablespace_name IN
('HOTEL_DATA', 'HOTEL_IDX', 'HOTEL_TEMP');

-- Verify administrator tablespace settings
SELECT username, default_tablespace, temporary_tablespace
FROM dba_users
WHERE username = 'ALICE_ADMIN';
```
