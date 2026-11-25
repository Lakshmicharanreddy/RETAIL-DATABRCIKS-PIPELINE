
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select effective_updated_at
from `retailflow_dev`.`analytics_marts`.`fct_customer_reviews`
where effective_updated_at is null



  
  
      
    ) dbt_internal_test