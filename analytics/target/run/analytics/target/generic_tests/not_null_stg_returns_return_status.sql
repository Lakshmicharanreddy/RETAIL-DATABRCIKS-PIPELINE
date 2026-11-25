
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select return_status
from `retailflow_dev`.`analytics_staging`.`stg_returns`
where return_status is null



  
  
      
    ) dbt_internal_test