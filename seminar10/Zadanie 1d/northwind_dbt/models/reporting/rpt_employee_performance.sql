select
    e.full_name                    as employee_name,
    count(distinct f.order_id)     as orders_count,
    round(sum(f.total_price), 2)   as revenue
from {{ ref('fact_order_items') }} f
join {{ ref('dim_employees') }} e on e.employee_key = f.employee_key
group by e.full_name
order by revenue desc
