
  
    

  create  table "northwind_dbt"."gold"."fact_order_items__dbt_tmp"
  
  
    as
  
  (
    select
    od.order_detail_id,
    od.order_id,
    dp.product_key,
    dc.customer_key,
    de.employee_key,
    dsh.shipper_key,
    to_char(o.order_date, 'YYYYMMDD')::int as order_date_key,
    od.quantity,
    od.unit_price,
    od.total_price
from "northwind_dbt"."silver"."stg_order_details" od
join      "northwind_dbt"."silver"."stg_orders"   o   on o.order_id     = od.order_id
join      "northwind_dbt"."gold"."dim_products"  dp  on dp.product_id  = od.product_id
left join "northwind_dbt"."gold"."dim_customers" dc  on dc.customer_id = o.customer_id
left join "northwind_dbt"."gold"."dim_employees" de  on de.employee_id = o.employee_id
left join "northwind_dbt"."gold"."dim_shippers"  dsh on dsh.shipper_id = o.shipper_id
  );
  