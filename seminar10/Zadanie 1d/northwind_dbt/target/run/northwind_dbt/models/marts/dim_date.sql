
  
    

  create  table "northwind_dbt"."gold"."dim_date__dbt_tmp"
  
  
    as
  
  (
    with bounds as (
    select
        min(order_date) as min_date,
        max(order_date) as max_date
    from "northwind_dbt"."silver"."stg_orders"
),

dates as (
    select
        generate_series(min_date::timestamp, max_date::timestamp, interval '1 day')::date as full_date
    from bounds
)

select
    to_char(full_date, 'YYYYMMDD')::int       as date_key,
    full_date,
    extract(day     from full_date)::int      as day_of_month,
    extract(month   from full_date)::int      as month_number,
    trim(to_char(full_date, 'Month'))         as month_name,
    extract(quarter from full_date)::int      as quarter,
    extract(year    from full_date)::int      as year,
    extract(isodow  from full_date)::int      as day_of_week,
    trim(to_char(full_date, 'Day'))           as day_name,
    extract(isodow  from full_date) in (6, 7) as is_weekend
from dates
  );
  