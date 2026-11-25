
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select product_id
from `retailflow_dev`.`analytics_staging`.`stg_customer_reviews`
where product_id is null



  
  
      
    ) dbt_internal_test