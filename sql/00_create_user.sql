-- Create the project schema (run as SYSTEM on XEPDB1)
CREATE USER hr_user IDENTIFIED BY <your_password>
  DEFAULT TABLESPACE users
  QUOTA UNLIMITED ON users;

GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW TO hr_user;