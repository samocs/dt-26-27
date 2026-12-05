select
    category_id,
    trim(category_name) as category_name,
    trim(description)   as description
from "northwind_dbt"."bronze"."categories"