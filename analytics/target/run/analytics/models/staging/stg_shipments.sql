
  
    
        create or replace table `retailflow_dev`.`analytics_staging`.`stg_shipments`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      --SHIPMENTS STAGING MODEL


SELECT 
      shipment_id,
      order_id,
      TRIM(warehouse_city) AS warehouse_city,
      TRIM(delivery_city) AS delivery_city,
      TRIM(shipping_method) AS shipping_method,
      dispatch_date,
      expected_delivery_date,
      actual_delivery_date,
      DATEDIFF(actual_delivery_date, dispatch_date) AS delivery_days,
      delivery_status,
      delayed_flag,
      shipment_updated_at, 
      _record_hash,
      _batch_id,
      _ingested_at,
      _source_file



          
FROM `retailflow_dev`.`raw`.`shipments`
  