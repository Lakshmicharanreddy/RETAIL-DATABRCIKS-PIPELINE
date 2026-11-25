
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select payment_status
from `retailflow_dev`.`analytics_marts`.`fct_orders`
where payment_status is null



  
  
      
    ) dbt_internal_test