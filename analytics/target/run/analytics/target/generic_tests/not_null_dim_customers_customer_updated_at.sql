
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select customer_updated_at
from `retailflow_dev`.`analytics_marts`.`dim_customers`
where customer_updated_at is null



  
  
      
    ) dbt_internal_test