
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select revenue_generated
from `retailflow_dev`.`analytics_staging`.`stg_marketing_campaigns`
where revenue_generated is null



  
  
      
    ) dbt_internal_test