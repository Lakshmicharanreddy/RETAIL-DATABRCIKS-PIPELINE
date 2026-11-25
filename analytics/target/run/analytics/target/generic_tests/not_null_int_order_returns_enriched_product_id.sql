
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select product_id
from `retailflow_dev`.`analytics_intermediate`.`int_order_returns_enriched`
where product_id is null



  
  
      
    ) dbt_internal_test