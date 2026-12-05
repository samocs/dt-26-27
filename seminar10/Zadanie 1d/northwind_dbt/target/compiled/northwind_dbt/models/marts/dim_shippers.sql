select
    row_number() over (order by shipper_id) as shipper_key,
    shipper_id,
    shipper_name,
    phone
from "northwind_dbt"."silver"."stg_shippers"