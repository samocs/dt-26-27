CREATE SCHEMA IF NOT EXISTS gold;

DROP TABLE IF EXISTS gold.fact_order_items;
DROP TABLE IF EXISTS gold.dim_customers;
DROP TABLE IF EXISTS gold.dim_employees;
DROP TABLE IF EXISTS gold.dim_products;
DROP TABLE IF EXISTS gold.dim_shippers;
DROP TABLE IF EXISTS gold.dim_date;

CREATE TABLE gold.dim_customers (
    customer_key   SERIAL PRIMARY KEY,
    customer_id    INT UNIQUE NOT NULL,
    customer_name  VARCHAR(100),
    contact_name   VARCHAR(100),
    address        VARCHAR(200),
    city           VARCHAR(100),
    postal_code    VARCHAR(20),
    country        VARCHAR(100)
);

CREATE TABLE gold.dim_employees (
    employee_key  SERIAL PRIMARY KEY,
    employee_id   INT UNIQUE NOT NULL,
    first_name    VARCHAR(50),
    last_name     VARCHAR(50),
    full_name     VARCHAR(101),
    birth_date    DATE
);

CREATE TABLE gold.dim_products (
    product_key           SERIAL PRIMARY KEY,
    product_id            INT UNIQUE NOT NULL,
    product_name          VARCHAR(100),
    unit                  VARCHAR(100),
    list_price            NUMERIC(10,2),
    category_name         VARCHAR(50),
    category_description  VARCHAR(200),
    supplier_name         VARCHAR(100),
    supplier_city         VARCHAR(100),
    supplier_country      VARCHAR(100)
);

CREATE TABLE gold.dim_shippers (
    shipper_key   SERIAL PRIMARY KEY,
    shipper_id    INT UNIQUE NOT NULL,
    shipper_name  VARCHAR(100),
    phone         VARCHAR(50)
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

CREATE TABLE gold.fact_order_items (
    order_detail_id  INT PRIMARY KEY,
    order_id         INT NOT NULL,
    product_key      INT NOT NULL REFERENCES gold.dim_products(product_key),
    customer_key     INT REFERENCES gold.dim_customers(customer_key),
    employee_key     INT REFERENCES gold.dim_employees(employee_key),
    shipper_key      INT REFERENCES gold.dim_shippers(shipper_key),
    order_date_key   INT REFERENCES gold.dim_date(date_key),
    quantity         INT,
    unit_price       NUMERIC(10,2),
    total_price      NUMERIC(12,2)
);

INSERT INTO gold.dim_customers
    (customer_id, customer_name, contact_name, address, city, postal_code, country)
SELECT customer_id, customer_name, contact_name, address, city, postal_code, country
FROM silver.v_customers;

INSERT INTO gold.dim_employees
    (employee_id, first_name, last_name, full_name, birth_date)
SELECT employee_id, first_name, last_name, full_name, birth_date
FROM silver.v_employees;

INSERT INTO gold.dim_products
    (product_id, product_name, unit, list_price, category_name, category_description,
     supplier_name, supplier_city, supplier_country)
SELECT p.product_id, p.product_name, p.unit, p.unit_price, c.category_name, c.description,
       s.supplier_name, s.city, s.country
FROM silver.v_products p
LEFT JOIN silver.v_categories c ON c.category_id = p.category_id
LEFT JOIN silver.v_suppliers  s ON s.supplier_id = p.supplier_id;

INSERT INTO gold.dim_shippers (shipper_id, shipper_name, phone)
SELECT shipper_id, shipper_name, phone
FROM silver.v_shippers;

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
    (SELECT MIN(order_date)::TIMESTAMP FROM silver.v_orders),
    (SELECT MAX(order_date)::TIMESTAMP FROM silver.v_orders),
    INTERVAL '1 day'
) AS g(d);

INSERT INTO gold.fact_order_items
    (order_detail_id, order_id, product_key, customer_key, employee_key, shipper_key,
     order_date_key, quantity, unit_price, total_price)
SELECT
    od.order_detail_id,
    od.order_id,
    dp.product_key,
    dc.customer_key,
    de.employee_key,
    dsh.shipper_key,
    TO_CHAR(o.order_date, 'YYYYMMDD')::INT,
    od.quantity,
    od.unit_price,
    od.total_price
FROM silver.v_order_details od
JOIN      silver.v_orders o     ON o.order_id = od.order_id
JOIN      gold.dim_products dp  ON dp.product_id = od.product_id
LEFT JOIN gold.dim_customers dc ON dc.customer_id = o.customer_id
LEFT JOIN gold.dim_employees de ON de.employee_id = o.employee_id
LEFT JOIN gold.dim_shippers dsh ON dsh.shipper_id = o.shipper_id;

SELECT
    (SELECT COUNT(*) FROM bronze.order_details)  AS bronze_riadkov,
    (SELECT COUNT(*) FROM gold.fact_order_items) AS fact_riadkov;

SELECT p.category_name, d.year, ROUND(SUM(f.total_price), 2) AS trzby
FROM gold.fact_order_items f
JOIN gold.dim_products p ON p.product_key = f.product_key
JOIN gold.dim_date d     ON d.date_key = f.order_date_key
GROUP BY p.category_name, d.year
ORDER BY d.year, trzby DESC;