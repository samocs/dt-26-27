select
    p.category_name,
    round(sum(f.total_price), 2)  as revenue,
    sum(f.quantity)               as units_sold,
    count(distinct f.order_id)    as orders_count
from {{ ref('fact_order_items') }} f
join {{ ref('dim_products') }} p on p.product_key = f.product_key
group by p.category_name
order by revenue desc
