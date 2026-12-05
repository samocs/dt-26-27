
  
    

  create  table "northwind_dbt"."gold"."dim_shippers__dbt_tmp"
  
  
    as
  
  (
    select
    row_number() over (order by shipper_id) as shipper_key,
    shipper_id,
    shipper_name,
    phone
from "northwind_dbt"."silver"."stg_shippers"
  );
  