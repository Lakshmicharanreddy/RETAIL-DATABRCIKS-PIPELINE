
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select order_item_id
from `retailflow_dev`.`analytics`.`stg_order_items`
where order_item_id is null



  
  
      
    ) dbt_internal_test