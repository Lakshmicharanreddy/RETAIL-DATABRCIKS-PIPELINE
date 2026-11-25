
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select discount_percentage
from `retailflow_dev`.`analytics_staging`.`stg_marketing_campaigns`
where discount_percentage is null



  
  
      
    ) dbt_internal_test