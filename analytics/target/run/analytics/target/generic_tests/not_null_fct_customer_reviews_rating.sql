
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select rating
from `retailflow_dev`.`analytics_marts`.`fct_customer_reviews`
where rating is null



  
  
      
    ) dbt_internal_test