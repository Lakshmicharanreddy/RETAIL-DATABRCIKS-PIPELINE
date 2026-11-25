
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select campaign_end_date
from `retailflow_dev`.`analytics_staging`.`stg_marketing_campaigns`
where campaign_end_date is null



  
  
      
    ) dbt_internal_test