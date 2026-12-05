CREATE SCHEMA IF NOT EXISTS gold;

DROP TABLE IF EXISTS gold.fact_ratings CASCADE;
DROP TABLE IF EXISTS gold.dim_users CASCADE;
DROP TABLE IF EXISTS gold.dim_books CASCADE;
DROP TABLE IF EXISTS gold.dim_date CASCADE;

CREATE TABLE gold.dim_users (
    user_key         SERIAL PRIMARY KEY,
    user_id          INT UNIQUE NOT NULL,
    first_name       VARCHAR(100),
    last_name        VARCHAR(100),
    full_name        VARCHAR(201),
    age              INT,
    age_group        VARCHAR(20),
    gender           VARCHAR(20),
    occupation_name  VARCHAR(100),
    education_level  VARCHAR(100)
);

CREATE TABLE gold.dim_books (
    book_key      SERIAL PRIMARY KEY,
    isbn          VARCHAR(50) UNIQUE NOT NULL,
    title         TEXT,
    author        VARCHAR(255),
    release_year  INT,
    publisher     VARCHAR(255)
);

CREATE TABLE gold.dim_date (
    date_key      INT PRIMARY KEY,
    full_date     DATE UNIQUE NOT NULL,
    day_of_month  INT,
    month_number  INT,
    month_name    VARCHAR(20),
    quarter       INT,
    year          INT,
    day_of_week   INT,
    day_name      VARCHAR(20),
    is_weekend    BOOLEAN
);

CREATE TABLE gold.fact_ratings (
    rating_id        SERIAL PRIMARY KEY,
    book_key         INT NOT NULL REFERENCES gold.dim_books(book_key),
    user_key         INT REFERENCES gold.dim_users(user_key),
    order_date_key   INT REFERENCES gold.dim_date(date_key),
    rating           NUMERIC(3,1),
    rating_timestamp TIMESTAMP
);

INSERT INTO gold.dim_users
    (user_id, first_name, last_name, full_name, age, age_group, gender, occupation_name, education_level)
SELECT
    u.user_id, u.first_name, u.last_name, u.full_name, u.age, u.age_group, u.gender,
    COALESCE(o.occupation_name, 'Unknown'),
    COALESCE(e.education_level_name, 'Unknown')
FROM silver.v_users u
LEFT JOIN silver.v_occupations o      ON o.occupation_id = u.occupation_id
LEFT JOIN silver.v_education_levels e ON e.education_id = u.education_id;

INSERT INTO gold.dim_books
    (isbn, title, author, release_year, publisher)
SELECT DISTINCT ON (isbn)
    isbn, title, author, release_year, publisher
FROM silver.v_books
ORDER BY isbn;

INSERT INTO gold.dim_date
    (date_key, full_date, day_of_month, month_number, month_name, quarter, year, day_of_week, day_name, is_weekend)
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT,
    d::DATE,
    EXTRACT(DAY     FROM d)::INT,
    EXTRACT(MONTH   FROM d)::INT,
    TRIM(TO_CHAR(d, 'Month')),
    EXTRACT(QUARTER FROM d)::INT,
    EXTRACT(YEAR    FROM d)::INT,
    EXTRACT(ISODOW  FROM d)::INT,
    TRIM(TO_CHAR(d, 'Day')),
    EXTRACT(ISODOW  FROM d) IN (6, 7)
FROM generate_series(
    (SELECT MIN(rating_timestamp)::TIMESTAMP FROM silver.v_ratings),
    (SELECT MAX(rating_timestamp)::TIMESTAMP FROM silver.v_ratings),
    INTERVAL '1 day'
) AS g(d);

INSERT INTO gold.fact_ratings
    (book_key, user_key, order_date_key, rating, rating_timestamp)
SELECT
    db.book_key,
    du.user_key,
    TO_CHAR(r.rating_date, 'YYYYMMDD')::INT,
    r.rating,
    r.rating_timestamp
FROM silver.v_ratings r
JOIN      gold.dim_books db ON db.isbn = r.isbn
LEFT JOIN gold.dim_users du ON du.user_id = r.user_id;

SELECT
    (SELECT COUNT(*) FROM bronze.ratings)    AS bronze_riadkov,
    (SELECT COUNT(*) FROM gold.fact_ratings) AS fact_riadkov;

SELECT b.title, d.year, COUNT(*) AS pocet_hodnoteni, ROUND(AVG(f.rating), 2) AS priemerne_hodnotenie
FROM gold.fact_ratings f
JOIN gold.dim_books b ON b.book_key = f.book_key
JOIN gold.dim_date d  ON d.date_key = f.order_date_key
GROUP BY b.title, d.year
ORDER BY pocet_hodnoteni DESC, priemerne_hodnotenie DESC
LIMIT 10;
