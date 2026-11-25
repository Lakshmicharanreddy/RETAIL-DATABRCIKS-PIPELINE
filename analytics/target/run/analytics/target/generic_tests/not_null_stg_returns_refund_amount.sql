
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select refund_amount
from `retailflow_dev`.`analytics_staging`.`stg_returns`
where refund_amount is null



  
  
      
    ) dbt_internal_test