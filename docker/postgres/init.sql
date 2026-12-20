\set ON_ERROR_STOP on

\getenv db_user DB_USER
\getenv db_password DB_PASSWORD
\getenv db_name POSTGRES_DB

BEGIN;

CREATE ROLE :"db_user" WITH
    LOGIN
    PASSWORD :'db_password'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOREPLICATION
    NOBYPASSRLS;

GRANT CONNECT ON DATABASE :"db_name" TO :"db_user";

GRANT USAGE, CREATE ON SCHEMA public TO :"db_user";

COMMIT;