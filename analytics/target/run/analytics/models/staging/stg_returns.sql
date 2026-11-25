
  
    
        create or replace table `retailflow_dev`.`analytics_staging`.`stg_returns`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      -- RETURNS STAGING MODEL

SELECT
    return_id,
    order_id,
    customer_id,
    product_id,
    return_date,
    TRIM(return_reason) AS return_reason,
    refund_amount,
    TRIM(return_status) AS return_status,
    return_updated_at, 
    _record_hash,
    _batch_id,
    _ingested_at,
    _source_file



FROM `retailflow_dev`.`raw`.`returns`
  