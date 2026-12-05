
  
    

  create  table "northwind_dbt"."gold"."dim_products__dbt_tmp"
  
  
    as
  
  (
    select
    row_number() over (order by p.product_id) as product_key,
    p.product_id,
    p.product_name,
    p.unit,
    p.unit_price                              as list_price,
    c.category_name,
    c.description                             as category_description,
    s.supplier_name,
    s.city                                    as supplier_city,
    s.country                                 as supplier_country
from "northwind_dbt"."silver"."stg_products" p
left join "northwind_dbt"."silver"."stg_categories" c on c.category_id = p.category_id
left join "northwind_dbt"."silver"."stg_suppliers"  s on s.supplier_id = p.supplier_id
  );
  