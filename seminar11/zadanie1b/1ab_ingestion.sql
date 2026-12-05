-- Active: 1790192869910@@127.0.0.1@5432@amazonbooks_elt
CREATE SCHEMA IF NOT EXISTS bronze;

DROP TABLE IF EXISTS bronze.occupations CASCADE;
CREATE TABLE bronze.occupations (
    occupation_id  INT,
    name           VARCHAR(100)
);

DROP TABLE IF EXISTS bronze.education_levels CASCADE;
CREATE TABLE bronze.education_levels (
    education_id   INT,
    name           VARCHAR(100)
);

DROP TABLE IF EXISTS bronze.users CASCADE;
CREATE TABLE bronze.users (
    user_id        INT,
    fname          VARCHAR(100),
    lname          VARCHAR(100),
    age            INT,
    gender         VARCHAR(20),
    occupation_id  INT,
    education_id   INT
);

DROP TABLE IF EXISTS bronze.books CASCADE;
CREATE TABLE bronze.books (
    isbn           VARCHAR(50),
    title          TEXT,
    author         VARCHAR(255),
    year           INT,
    publisher      VARCHAR(255)
);

DROP TABLE IF EXISTS bronze.ratings CASCADE;
CREATE TABLE bronze.ratings (
    isbn           VARCHAR(50),
    user_id        INT,
    rating         NUMERIC(3,1),
    datetime       TIMESTAMP
);

-- Príkazy pre nahrávanie CSV dát do PostgreSQL (upravte cestu k zložke /data ako potrebuje vaša lokálna inštalácia)
COPY bronze.occupations      FROM 'D:/dt-26-27/seminar11/amazonbooks_sql_pipeline/data/occupations.csv'      WITH (FORMAT csv, HEADER true, DELIMITER ',');
COPY bronze.education_levels FROM 'D:/dt-26-27/seminar11/amazonbooks_sql_pipeline/data/education_levels.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',');
COPY bronze.users            FROM 'D:/dt-26-27/seminar11/amazonbooks_sql_pipeline/data/users.csv'            WITH (FORMAT csv, HEADER true, DELIMITER ',');
COPY bronze.books            FROM 'D:/dt-26-27/seminar11/amazonbooks_sql_pipeline/data/books.csv'            WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'WIN1252');
COPY bronze.ratings          FROM 'D:/dt-26-27/seminar11/amazonbooks_sql_pipeline/data/ratings.csv'          WITH (FORMAT csv, HEADER true, DELIMITER ',');

SELECT 'occupations' AS tabulka, COUNT(*) AS riadkov FROM bronze.occupations
UNION ALL SELECT 'education_levels', COUNT(*) FROM bronze.education_levels
UNION ALL SELECT 'users',            COUNT(*) FROM bronze.users
UNION ALL SELECT 'books',            COUNT(*) FROM bronze.books
UNION ALL SELECT 'ratings',          COUNT(*) FROM bronze.ratings;
