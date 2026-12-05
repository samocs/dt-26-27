
  create view "northwind_dbt"."silver"."stg_employees__dbt_tmp"
    
    
  as (
    select
    employee_id,
    trim(first_name)                           as first_name,
    trim(last_name)                            as last_name,
    trim(first_name) || ' ' || trim(last_name) as full_name,
    birth_date
from "northwind_dbt"."bronze"."employees"
  );