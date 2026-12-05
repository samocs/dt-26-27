
  
    

  create  table "northwind_dbt"."gold"."dim_customers__dbt_tmp"
  
  
    as
  
  (
    select
    row_number() over (order by customer_id) as customer_key,
    customer_id,
    customer_name,
    contact_name,
    address,
    city,
    postal_code,
    country
from "northwind_dbt"."silver"."stg_customers"
  );
  