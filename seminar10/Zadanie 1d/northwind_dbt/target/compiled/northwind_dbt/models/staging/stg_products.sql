select
    product_id,
    trim(product_name) as product_name,
    supplier_id,
    category_id,
    trim(unit)         as unit,
    price              as unit_price
from "northwind_dbt"."bronze"."products"