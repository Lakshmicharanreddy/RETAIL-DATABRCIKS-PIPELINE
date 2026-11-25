
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select return_id
from `retailflow_dev`.`analytics_intermediate`.`int_order_returns_enriched`
where return_id is null



  
  
      
    ) dbt_internal_test