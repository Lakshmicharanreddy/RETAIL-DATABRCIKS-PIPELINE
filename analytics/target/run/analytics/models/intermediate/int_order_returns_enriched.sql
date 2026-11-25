
  
    
        create or replace table `retailflow_dev`.`analytics_intermediate`.`int_order_returns_enriched`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      WITH returns AS (
    SELECT * FROM `retailflow_dev`.`analytics_staging`.`stg_returns`
),

orders AS (
    SELECT * FROM `retailflow_dev`.`analytics_staging`.`stg_orders`
),

customers AS (
    SELECT * FROM `retailflow_dev`.`analytics_staging`.`stg_customers`
),

products AS (
    SELECT * FROM `retailflow_dev`.`analytics_staging`.`stg_products`
)

SELECT
    -- Return Core Keys & Measures (Grain = 1 Return)
    r.return_id,
    r.order_id,
    r.customer_id,
    r.product_id,
    r.return_date,
    r.return_reason,
    r.refund_amount,
    r.return_status,

    -- Order Descriptive Context (Order financial totals excluded)
    o.order_date,
    o.order_time,
    o.order_status,
    o.shipping_method,
    o.delivery_city,
    o.delivery_state,
    o.coupon_code,
    o.marketing_channel,
    o.campaign_id,

    -- Customer Descriptive Context (Additive customer totals excluded)
    c.customer_signup_date,
    c.gender AS customer_gender,
    c.age AS customer_age,
    c.age_group AS customer_age_group,
    c.state AS customer_state,
    c.city AS customer_city,
    c.pincode_prefix AS customer_pincode_prefix,
    c.customer_segment,
    c.preferred_device,
    c.preferred_payment_method,
    c.acquisition_channel,
    c.last_order_date AS customer_last_order_date,
    c.average_order_value AS customer_avg_order_value,
    c.customer_status,
    c.loyalty_tier,

    -- Product Descriptive Context (Catalog price/stock metrics excluded)
    p.product_name,
    p.category,
    p.subcategory,
    p.brand,
    p.product_launch_date,
    p.product_type,

    -- Business Update Watermarks
    r.return_updated_at,
    o.order_updated_at,
    p.product_updated_at,
    GREATEST(
        r.return_updated_at,
        COALESCE(o.order_updated_at, r.return_updated_at),
        COALESCE(p.product_updated_at, r.return_updated_at)
    ) AS effective_updated_at

FROM returns r
LEFT JOIN orders o
    ON r.order_id = o.order_id
LEFT JOIN customers c
    ON r.customer_id = c.customer_id
LEFT JOIN products p
    ON r.product_id = p.product_id
  