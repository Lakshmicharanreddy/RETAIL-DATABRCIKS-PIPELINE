
  
  
  
  create or replace view `retailflow_dev`.`analytics_staging`.`stg_orders`
  
  as (
    SELECT 
    order_id,
    customer_id,
    order_date,
    CAST(order_time AS STRING) AS order_time,
    TRIM(order_status) AS order_status,
    TRIM(shipping_method) AS shipping_method,
    TRIM(delivery_city) AS delivery_city,
    TRIM(delivery_state) AS delivery_state,
    coupon_code,
    discount_percentage,
    TRIM(marketing_channel) AS marketing_channel,
    subtotal,
    shipping_fee,
    tax_amount,
    final_amount,
    campaign_id,
    order_updated_at, 
    _record_hash,
    _batch_id,
    _ingested_at,
    _source_file



FROM `retailflow_dev`.`raw`.`orders`
  )
