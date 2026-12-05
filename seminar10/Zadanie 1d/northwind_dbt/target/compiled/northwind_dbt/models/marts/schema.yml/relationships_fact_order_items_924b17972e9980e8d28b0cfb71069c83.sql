
    
    

with child as (
    select employee_key as from_field
    from "northwind_dbt"."gold"."fact_order_items"
    where employee_key is not null
),

parent as (
    select employee_key as to_field
    from "northwind_dbt"."gold"."dim_employees"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


