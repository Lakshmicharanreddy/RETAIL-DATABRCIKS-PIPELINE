
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select order_updated_at
from `retailflow_dev`.`analytics_marts`.`fct_order_items`
where order_updated_at is null



  
  
      
    ) dbt_internal_test