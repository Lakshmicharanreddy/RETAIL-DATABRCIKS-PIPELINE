
  
    
        create or replace table `retailflow_dev`.`analytics_intermediate`.`int_orders_enriched`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      WITH orders AS (
    SELECT * FROM `retailflow_dev`.`analytics_staging`.`stg_orders`
),

customers AS (
    SELECT * FROM `retailflow_dev`.`analytics_staging`.`stg_customers`
),

payments AS (
    SELECT * FROM `retailflow_dev`.`analytics_staging`.`stg_payments`
),

shipments AS (
    SELECT * FROM `retailflow_dev`.`analytics_staging`.`stg_shipments`
),

marketing_campaigns AS (
    SELECT * FROM `retailflow_dev`.`analytics_staging`.`stg_marketing_campaigns`
)

SELECT
    -- Order Core Keys & Dates
    o.order_id,
    o.customer_id,
    o.campaign_id,
    o.order_date,
    o.order_time,
    o.order_status,

    -- Order Logistics & Financials
    o.shipping_method,
    o.delivery_city,
    o.delivery_state,
    o.coupon_code,
    o.discount_percentage AS order_discount_percentage,
    o.marketing_channel,
    o.subtotal,
    o.shipping_fee,
    o.tax_amount,
    o.final_amount,
    o.order_updated_at,
    p.payment_updated_at,
    s.shipment_updated_at,
    GREATEST(
        o.order_updated_at,
        COALESCE(p.payment_updated_at, o.order_updated_at),
        COALESCE(s.shipment_updated_at, o.order_updated_at)
    ) AS effective_updated_at,

    -- Customer Context (Non-additive customer-level profile attributes)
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
    c.total_orders AS customer_lifetime_orders,
    c.total_spend AS customer_lifetime_spend,
    c.last_order_date AS customer_last_order_date,
    c.average_order_value AS customer_avg_order_value,
    c.customer_status,
    c.loyalty_tier,

    -- Payment Context (1-to-1)
    p.payment_id,
    p.payment_date,
    p.payment_method,
    p.payment_status,
    p.amount_paid,
    p.transaction_fee,
    p.refund_amount,

    -- Shipment Context (1-to-1, duplicate columns aliased)
    s.shipment_id,
    s.warehouse_city,
    s.delivery_city AS shipment_delivery_city,
    s.shipping_method AS shipment_shipping_method,
    s.dispatch_date,
    s.expected_delivery_date,
    s.actual_delivery_date,
    s.delivery_days,
    s.delivery_status,
    s.delayed_flag,

    -- Marketing Campaign Descriptive Context (Aggregate campaign metrics excluded to prevent double-counting)
    mc.campaign_name,
    mc.channel AS campaign_channel,
    mc.campaign_start_date,
    mc.campaign_end_date,
    mc.campaign_type,
    mc.target_segment AS campaign_target_segment,
    mc.discount_percentage AS campaign_discount_percentage

FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
LEFT JOIN payments p
    ON o.order_id = p.order_id
LEFT JOIN shipments s
    ON o.order_id = s.order_id
LEFT JOIN marketing_campaigns mc
    ON o.campaign_id = mc.campaign_id
  