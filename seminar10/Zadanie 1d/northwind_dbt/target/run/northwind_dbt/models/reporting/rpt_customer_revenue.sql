
  
    

  create  table "northwind_dbt"."reporting"."rpt_customer_revenue__dbt_tmp"
  
  
    as
  
  (
    select
    c.customer_name,
    c.country,
    round(sum(f.total_price), 2)                              as revenue,
    count(distinct f.order_id)                                as orders_count,
    rank() over (order by sum(f.total_price) desc)            as revenue_rank
from "northwind_dbt"."gold"."fact_order_items" f
join "northwind_dbt"."gold"."dim_customers" c on c.customer_key = f.customer_key
group by c.customer_name, c.country
order by revenue desc
  );
  