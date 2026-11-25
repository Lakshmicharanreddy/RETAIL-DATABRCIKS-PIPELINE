
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select customer_id
from `retailflow_dev`.`analytics_intermediate`.`int_customer_reviews_enriched`
where customer_id is null



  
  
      
    ) dbt_internal_test