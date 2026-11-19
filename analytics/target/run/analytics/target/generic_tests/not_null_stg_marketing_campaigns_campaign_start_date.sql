
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select campaign_start_date
from `retailflow_dev`.`analytics`.`stg_marketing_campaigns`
where campaign_start_date is null



  
  
      
    ) dbt_internal_test