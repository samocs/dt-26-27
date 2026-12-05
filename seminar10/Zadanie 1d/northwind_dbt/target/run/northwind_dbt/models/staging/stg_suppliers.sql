
  create view "northwind_dbt"."silver"."stg_suppliers__dbt_tmp"
    
    
  as (
    select
    supplier_id,
    trim(supplier_name) as supplier_name,
    trim(contact_name)  as contact_name,
    trim(city)          as city,
    trim(country)       as country
from "northwind_dbt"."bronze"."suppliers"
  );