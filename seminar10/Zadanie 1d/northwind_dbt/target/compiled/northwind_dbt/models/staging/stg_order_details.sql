select
    od.order_detail_id,
    od.order_id,
    od.product_id,
    od.quantity,
    p.unit_price,
    round(od.quantity * p.unit_price, 2) as total_price
from "northwind_dbt"."bronze"."order_details" od
join "northwind_dbt"."silver"."stg_products" p
    on p.product_id = od.product_id