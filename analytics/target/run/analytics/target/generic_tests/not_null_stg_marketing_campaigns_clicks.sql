
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select clicks
from `retailflow_dev`.`analytics_staging`.`stg_marketing_campaigns`
where clicks is null



  
  
      
    ) dbt_internal_test