
  
    

  create  table "northwind_dbt"."gold"."dim_employees__dbt_tmp"
  
  
    as
  
  (
    select
    row_number() over (order by employee_id) as employee_key,
    employee_id,
    first_name,
    last_name,
    full_name,
    birth_date
from "northwind_dbt"."silver"."stg_employees"
  );
  