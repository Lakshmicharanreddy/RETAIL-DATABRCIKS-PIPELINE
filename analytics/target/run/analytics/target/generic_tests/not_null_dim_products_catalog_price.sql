
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select catalog_price
from `retailflow_dev`.`analytics_marts`.`dim_products`
where catalog_price is null



  
  
      
    ) dbt_internal_test