
  
    

  create  table "northwind_dbt"."reporting"."rpt_monthly_revenue__dbt_tmp"
  
  
    as
  
  (
    select
    d.year,
    d.month_number,
    to_char(d.full_date, 'YYYY-MM')                        as year_month,
    round(sum(f.total_price), 2)                           as revenue,
    count(distinct f.order_id)                             as orders_count,
    round(sum(f.total_price) / count(distinct f.order_id), 2) as avg_order_value
from "northwind_dbt"."gold"."fact_order_items" f
join "northwind_dbt"."gold"."dim_date" d on d.date_key = f.order_date_key
group by 1, 2, 3
order by 1, 2
  );
  