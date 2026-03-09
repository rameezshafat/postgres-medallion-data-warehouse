/*
PostgreSQL bootstrap script.
Run this while connected to your target PostgreSQL database.
It creates the bronze, silver, and gold schemas if they do not exist.
*/

CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;
