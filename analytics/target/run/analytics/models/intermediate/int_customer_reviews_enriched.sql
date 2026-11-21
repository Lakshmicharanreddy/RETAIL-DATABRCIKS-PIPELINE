
  
  
  
  create or replace view `retailflow_dev`.`analytics`.`int_customer_reviews_enriched`
  
  as (
    WITH reviews AS (
    SELECT * FROM `retailflow_dev`.`analytics`.`stg_customer_reviews`
),

orders AS (
    SELECT * FROM `retailflow_dev`.`analytics`.`stg_orders`
),

customers AS (
    SELECT * FROM `retailflow_dev`.`analytics`.`stg_customers`
),

products AS (
    SELECT * FROM `retailflow_dev`.`analytics`.`stg_products`
)

SELECT
    -- Review Core Keys & Measures 
    r.review_id,
    r.order_id,
    r.customer_id,
    r.product_id,
    r.review_date,
    r.rating,
    r.review_sentiment,
    r.verified_purchase,

    -- Order Descriptive Context 
    o.order_date,
    o.order_status,
    o.shipping_method,
    o.delivery_city,
    o.delivery_state,
    o.marketing_channel,
    o.campaign_id,

    -- Customer Descriptive Context 

    c.gender AS customer_gender,
    c.age_group AS customer_age_group,
    c.state AS customer_state,
    c.city AS customer_city,
    c.customer_segment,
    c.loyalty_tier,

    -- Product Descriptive Context 
    
    p.product_name,
    p.category,
    p.subcategory,
    p.brand,
    p.product_type

FROM reviews r
LEFT JOIN orders o
    ON r.order_id = o.order_id
LEFT JOIN customers c
    ON r.customer_id = c.customer_id
LEFT JOIN products p
    ON r.product_id = p.product_id
  )
