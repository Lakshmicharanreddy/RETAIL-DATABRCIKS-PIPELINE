
      
  
    
        create or replace table `retailflow_dev`.`analytics_snapshots`.`customers_snapshot`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      select *,
        md5(coalesce(cast(customer_id as string ), '')
         || '|' || coalesce(cast(customer_updated_at as string ), '')
        ) as dbt_scd_id,
        customer_updated_at as dbt_updated_at,
        customer_updated_at as dbt_valid_from,
        
  
  coalesce(nullif(customer_updated_at, customer_updated_at), null)
  as dbt_valid_to

    from (
        select * from `retailflow_dev`.`analytics_staging`.`stg_customers`
    ) sbq


  
  