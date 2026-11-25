
  
    
        create or replace table `retailflow_dev`.`analytics_staging`.`stg_customers`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      --CUSTOMERS STAGING MODEL

SELECT 
    customer_id,
    customer_signup_date,
    TRIM(gender) AS gender,
    age,
    age_group,
    TRIM(state) AS state,
    TRIM(city) AS city,
    pincode_prefix,
    TRIM(customer_segment) AS customer_segment,
    TRIM(preferred_device) AS preferred_device,
    TRIM(preferred_payment_method) AS preferred_payment_method,
    TRIM(acquisition_channel) AS acquisition_channel,
    total_orders,
    total_spend,
    last_order_date,
    average_order_value,
    TRIM(customer_status) AS customer_status,
    TRIM(loyalty_tier) AS loyalty_tier,
    customer_updated_at, 
    _record_hash,
    _batch_id,
    _ingested_at,
    _source_file


FROM `retailflow_dev`.`raw`.`customers`
  