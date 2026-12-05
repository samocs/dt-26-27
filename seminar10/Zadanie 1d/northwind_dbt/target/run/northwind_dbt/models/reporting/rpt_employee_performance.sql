
  
    

  create  table "northwind_dbt"."reporting"."rpt_employee_performance__dbt_tmp"
  
  
    as
  
  (
    select
    e.full_name                    as employee_name,
    count(distinct f.order_id)     as orders_count,
    round(sum(f.total_price), 2)   as revenue
from "northwind_dbt"."gold"."fact_order_items" f
join "northwind_dbt"."gold"."dim_employees" e on e.employee_key = f.employee_key
group by e.full_name
order by revenue desc
  );
  