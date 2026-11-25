
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select order_id
from `retailflow_dev`.`analytics_intermediate`.`int_customer_reviews_enriched`
where order_id is null



  
  
      
    ) dbt_internal_test