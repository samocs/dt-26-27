CREATE SCHEMA IF NOT EXISTS silver;

CREATE OR REPLACE VIEW silver.v_categories AS
SELECT
    category_id,
    TRIM(category_name) AS category_name,
    TRIM(description)   AS description
FROM bronze.categories;

CREATE OR REPLACE VIEW silver.v_customers AS
SELECT
    customer_id,
    TRIM(customer_name)                              AS customer_name,
    TRIM(contact_name)                               AS contact_name,
    TRIM(address)                                    AS address,
    TRIM(city)                                       AS city,
    COALESCE(NULLIF(TRIM(postal_code), ''), 'N/A')   AS postal_code,
    TRIM(country)                                    AS country
FROM bronze.customers;

CREATE OR REPLACE VIEW silver.v_employees AS
SELECT
    employee_id,
    TRIM(first_name)                           AS first_name,
    TRIM(last_name)                            AS last_name,
    TRIM(first_name) || ' ' || TRIM(last_name) AS full_name,
    birth_date
FROM bronze.employees;

CREATE OR REPLACE VIEW silver.v_shippers AS
SELECT
    shipper_id,
    TRIM(shipper_name) AS shipper_name,
    TRIM(phone)        AS phone
FROM bronze.shippers;

CREATE OR REPLACE VIEW silver.v_suppliers AS
SELECT
    supplier_id,
    TRIM(supplier_name)                              AS supplier_name,
    TRIM(contact_name)                               AS contact_name,
    TRIM(city)                                       AS city,
    TRIM(country)                                    AS country
FROM bronze.suppliers;

CREATE OR REPLACE VIEW silver.v_products AS
SELECT
    product_id,
    TRIM(product_name) AS product_name,
    supplier_id,
    category_id,
    TRIM(unit)         AS unit,
    price              AS unit_price
FROM bronze.products;

CREATE OR REPLACE VIEW silver.v_orders AS
SELECT
    order_id,
    customer_id,
    employee_id,
    order_date,
    shipper_id
FROM bronze.orders;

CREATE OR REPLACE VIEW silver.v_order_details AS
SELECT
    od.order_detail_id,
    od.order_id,
    od.product_id,
    od.quantity,
    p.price                              AS unit_price,
    ROUND(od.quantity * p.price, 2)      AS total_price
FROM bronze.order_details od
JOIN bronze.products p ON p.product_id = od.product_id;