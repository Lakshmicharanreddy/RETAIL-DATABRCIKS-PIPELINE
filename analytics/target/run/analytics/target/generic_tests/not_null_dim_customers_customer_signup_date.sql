
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select customer_signup_date
from `retailflow_dev`.`analytics_marts`.`dim_customers`
where customer_signup_date is null



  
  
      
    ) dbt_internal_test