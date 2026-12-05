select
    od.order_detail_id,
    od.order_id,
    od.product_id,
    od.quantity,
    p.unit_price,
    round(od.quantity * p.unit_price, 2) as total_price
from {{ source('bronze', 'order_details') }} od
join {{ ref('stg_products') }} p
    on p.product_id = od.product_id
