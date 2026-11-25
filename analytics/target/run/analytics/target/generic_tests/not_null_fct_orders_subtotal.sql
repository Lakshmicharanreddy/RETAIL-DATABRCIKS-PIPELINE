
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select subtotal
from `retailflow_dev`.`analytics_marts`.`fct_orders`
where subtotal is null



  
  
      
    ) dbt_internal_test