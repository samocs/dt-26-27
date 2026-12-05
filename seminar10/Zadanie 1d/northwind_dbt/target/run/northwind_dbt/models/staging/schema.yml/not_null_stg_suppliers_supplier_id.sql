
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select supplier_id
from "northwind_dbt"."silver"."stg_suppliers"
where supplier_id is null



  
  
      
    ) dbt_internal_test