
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  SELECT *
FROM `retailflow_dev`.`analytics_staging`.`stg_shipments`

WHERE
    (actual_delivery_date IS NOT NULL
     AND actual_delivery_date < dispatch_date)

    OR

    (expected_delivery_date IS NOT NULL
     AND expected_delivery_date < dispatch_date)
  
  
      
    ) dbt_internal_test