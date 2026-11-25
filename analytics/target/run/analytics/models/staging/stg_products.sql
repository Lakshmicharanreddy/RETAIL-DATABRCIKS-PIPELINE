
  
    
        create or replace table `retailflow_dev`.`analytics_staging`.`stg_products`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      --PRODUCTS STAGING MODEL


SELECT
    product_id,
    product_name,
    category,
    subcategory,
    brand,
    price,
    cost_price,
    discount_range,
    rating_average,
    rating_count,
    stock_quantity,
    product_launch_date,
    product_type,
    return_rate_baseline,
    product_updated_at, 
    _record_hash,
    _batch_id,
    _ingested_at,
    _source_file




FROM `retailflow_dev`.`raw`.`products`
  