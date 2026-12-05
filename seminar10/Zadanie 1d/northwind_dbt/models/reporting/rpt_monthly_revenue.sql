select
    d.year,
    d.month_number,
    to_char(d.full_date, 'YYYY-MM')                        as year_month,
    round(sum(f.total_price), 2)                           as revenue,
    count(distinct f.order_id)                             as orders_count,
    round(sum(f.total_price) / count(distinct f.order_id), 2) as avg_order_value
from {{ ref('fact_order_items') }} f
join {{ ref('dim_date') }} d on d.date_key = f.order_date_key
group by 1, 2, 3
order by 1, 2
