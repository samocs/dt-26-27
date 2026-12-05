CREATE SCHEMA IF NOT EXISTS silver;

CREATE OR REPLACE VIEW silver.v_occupations AS
SELECT
    occupation_id,
    TRIM(name) AS occupation_name
FROM bronze.occupations;

CREATE OR REPLACE VIEW silver.v_education_levels AS
SELECT
    education_id,
    TRIM(name) AS education_level_name
FROM bronze.education_levels;

CREATE OR REPLACE VIEW silver.v_users AS
SELECT
    user_id,
    TRIM(fname)                                    AS first_name,
    TRIM(lname)                                    AS last_name,
    TRIM(fname) || ' ' || TRIM(lname)              AS full_name,
    age,
    CASE 
        WHEN age < 18 THEN '<18'
        WHEN age BETWEEN 18 AND 24 THEN '18-24'
        WHEN age BETWEEN 25 AND 34 THEN '25-34'
        WHEN age BETWEEN 35 AND 49 THEN '35-49'
        WHEN age BETWEEN 50 AND 64 THEN '50-64'
        WHEN age >= 65 THEN '65+'
        ELSE 'Unknown'
    END                                            AS age_group,
    UPPER(TRIM(gender))                            AS gender,
    occupation_id,
    education_id
FROM bronze.users;

CREATE OR REPLACE VIEW silver.v_books AS
SELECT
    UPPER(TRIM(isbn))                              AS isbn,
    TRIM(title)                                    AS title,
    TRIM(author)                                   AS author,
    year                                           AS release_year,
    TRIM(publisher)                                AS publisher
FROM bronze.books;

CREATE OR REPLACE VIEW silver.v_ratings AS
SELECT
    UPPER(TRIM(isbn))                              AS isbn,
    user_id,
    rating,
    datetime                                       AS rating_timestamp,
    datetime::DATE                                 AS rating_date
FROM bronze.ratings;
