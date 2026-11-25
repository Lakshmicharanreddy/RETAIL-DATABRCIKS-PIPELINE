
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select item_updated_at
from `retailflow_dev`.`analytics_marts`.`fct_order_items`
where item_updated_at is null



  
  
      
    ) dbt_internal_test