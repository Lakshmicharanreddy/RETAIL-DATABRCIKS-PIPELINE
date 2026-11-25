
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select target_segment
from `retailflow_dev`.`analytics_staging`.`stg_marketing_campaigns`
where target_segment is null



  
  
      
    ) dbt_internal_test