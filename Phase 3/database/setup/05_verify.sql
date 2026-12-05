```sql
/*
Project: Hotel Management System
Student Name: UMUTONI HIGIRO Alice
Student ID: 29032
Group: A
Course: INSY 8311 - Database Development with PL/SQL
Phase: III - Database (PDB) Creation
Description: Verifies PDB, administrator, tablespaces and archive mode.
*/

-- Connect as SYSDBA

-- 1. Verify PDB existence and status
SHOW PDBS;

-- 2. Switch to project PDB
ALTER SESSION SET CONTAINER = a_29032_alice_hotel_db;

SHOW CON_NAME;

-- 3. Verify administrator account
SELECT username, account_status,
       default_tablespace, temporary_tablespace
FROM dba_users
WHERE username = 'ALICE_ADMIN';

-- 4. Verify administrator roles
SELECT granted_role
FROM dba_role_privs
WHERE grantee = 'ALICE_ADMIN';

-- 5. Verify tablespaces
SELECT tablespace_name, contents, status
FROM dba_tablespaces
WHERE tablespace_name IN
('HOTEL_DATA', 'HOTEL_IDX', 'HOTEL_TEMP');

-- 6. Verify datafile sizes and autoextend settings
SELECT tablespace_name, bytes/1024/1024 AS size_mb,
       autoextensible, maxbytes/1024/1024 AS max_size_mb
FROM dba_data_files
