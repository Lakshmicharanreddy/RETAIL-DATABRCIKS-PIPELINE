
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select return_reason
from `retailflow_dev`.`analytics_staging`.`stg_returns`
where return_reason is null



  
  
      
    ) dbt_internal_test