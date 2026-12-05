
  create view "northwind_dbt"."silver"."stg_orders__dbt_tmp"
    
    
  as (
    select
    order_id,
    customer_id,
    employee_id,
    order_date,
    shipper_id
from "northwind_dbt"."bronze"."orders"
  );