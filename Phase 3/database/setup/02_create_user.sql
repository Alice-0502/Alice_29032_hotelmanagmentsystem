/*
Project: Hotel Management System
Student Name: UMUTONI HIGIRO Alice
Student ID: 29032
Group: A
Course: INSY 8311 - Database Development with PL/SQL
Phase: III - Database (PDB) Creation
Description: Configures the PDB administrator account.
*/

-- Connect as SYSDBA
-- Switch to the project PDB

ALTER SESSION SET CONTAINER = a_29032_alice_hotel_db;

-- Check whether the administrator account exists
SELECT username, account_status
FROM dba_users
WHERE username = 'ALICE_ADMIN';

-- Grant DBA privileges
GRANT DBA TO alice_admin;

-- Set password and unlock the account
ALTER USER alice_admin
IDENTIFIED BY Alice ACCOUNT UNLOCK;

-- Verify granted roles
SELECT granted_role
FROM dba_role_privs
WHERE grantee = 'ALICE_ADMIN';

-- Verify administrator account
SELECT username, account_status
FROM dba_users
WHERE username = 'ALICE_ADMIN';
