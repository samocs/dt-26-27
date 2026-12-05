-- Active: 1790192869910@@127.0.0.1@5432@northwind_dbt
CREATE SCHEMA IF NOT EXISTS bronze;

DROP TABLE IF EXISTS bronze.categories CASCADE;
CREATE TABLE bronze.categories (
    category_id    INT,
    category_name  VARCHAR(50),
    description    VARCHAR(200)
);

DROP TABLE IF EXISTS bronze.customers CASCADE;
CREATE TABLE bronze.customers (
    customer_id    INT,
    customer_name  VARCHAR(100),
    contact_name   VARCHAR(100), 
    address        VARCHAR(200),
    city           VARCHAR(100),
    postal_code    VARCHAR(20),
    country        VARCHAR(100)
);

DROP TABLE IF EXISTS bronze.employees CASCADE;
CREATE TABLE bronze.employees (
    employee_id  INT,
    last_name    VARCHAR(50),
    first_name   VARCHAR(50),
    birth_date   DATE,
    photo        VARCHAR(100),
    notes        TEXT
);

DROP TABLE IF EXISTS bronze.shippers CASCADE;
CREATE TABLE bronze.shippers (
    shipper_id    INT,
    shipper_name  VARCHAR(100),
    phone         VARCHAR(50)
);

DROP TABLE IF EXISTS bronze.suppliers CASCADE;
CREATE TABLE bronze.suppliers (
    supplier_id    INT,
    supplier_name  VARCHAR(100),
    contact_name   VARCHAR(100),
    address        VARCHAR(200),
    city           VARCHAR(100),
    postal_code    VARCHAR(20),
    country        VARCHAR(100),
    phone          VARCHAR(50)
);

DROP TABLE IF EXISTS bronze.products CASCADE;
CREATE TABLE bronze.products (
    product_id    INT,
    product_name  VARCHAR(100),
    supplier_id   INT,
    category_id   INT,
    unit          VARCHAR(100),
    price         NUMERIC(10,2)
);

DROP TABLE IF EXISTS bronze.orders CASCADE;
CREATE TABLE bronze.orders (
    order_id     INT,
    customer_id  INT,
    employee_id  INT,
    order_date   DATE,
    shipper_id   INT
);

DROP TABLE IF EXISTS bronze.order_details CASCADE;
CREATE TABLE bronze.order_details (
    order_detail_id  INT,
    order_id         INT,
    product_id       INT,
    quantity         INT
);

COPY bronze.categories    FROM 'D:/dt-26-27/seminar10/Zadanie 1d/northwind_dbt/ingestion/data/categories.csv'   WITH (FORMAT csv, HEADER true, DELIMITER ';');
COPY bronze.customers     FROM 'D:/dt-26-27/seminar10/Zadanie 1d/northwind_dbt/ingestion/data/customers.csv'    WITH (FORMAT csv, HEADER true, DELIMITER ';');
COPY bronze.employees     FROM 'D:/dt-26-27/seminar10/Zadanie 1d/northwind_dbt/ingestion/data/employees.csv'    WITH (FORMAT csv, HEADER true, DELIMITER ';');
COPY bronze.shippers      FROM 'D:/dt-26-27/seminar10/Zadanie 1d/northwind_dbt/ingestion/data/shippers.csv'     WITH (FORMAT csv, HEADER true, DELIMITER ';');
COPY bronze.suppliers     FROM 'D:/dt-26-27/seminar10/Zadanie 1d/northwind_dbt/ingestion/data/suppliers.csv'    WITH (FORMAT csv, HEADER true, DELIMITER ';');
COPY bronze.products      FROM 'D:/dt-26-27/seminar10/Zadanie 1d/northwind_dbt/ingestion/data/products.csv'     WITH (FORMAT csv, HEADER true, DELIMITER ';');
COPY bronze.orders        FROM 'D:/dt-26-27/seminar10/Zadanie 1d/northwind_dbt/ingestion/data/orders.csv'       WITH (FORMAT csv, HEADER true, DELIMITER ';');
COPY bronze.order_details FROM 'D:/dt-26-27/seminar10/Zadanie 1d/northwind_dbt/ingestion/data/orderdetails.csv' WITH (FORMAT csv, HEADER true, DELIMITER ';');

SELECT 'categories' AS tabulka, COUNT(*) AS riadkov FROM bronze.categories
UNION ALL SELECT 'customers',     COUNT(*) FROM bronze.customers
UNION ALL SELECT 'employees',     COUNT(*) FROM bronze.employees
UNION ALL SELECT 'shippers',      COUNT(*) FROM bronze.shippers
UNION ALL SELECT 'suppliers',     COUNT(*) FROM bronze.suppliers
UNION ALL SELECT 'products',      COUNT(*) FROM bronze.products
UNION ALL SELECT 'orders',        COUNT(*) FROM bronze.orders
UNION ALL SELECT 'order_details', COUNT(*) FROM bronze.order_details;

