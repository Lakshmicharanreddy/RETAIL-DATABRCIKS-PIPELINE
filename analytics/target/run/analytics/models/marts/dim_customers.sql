
  
    
        create or replace table `retailflow_dev`.`analytics_marts`.`dim_customers`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      WITH customers AS (
    SELECT * FROM `retailflow_dev`.`analytics_staging`.`stg_customers`
)

SELECT
    -- 1. Primary Key
    customer_id,

    -- 2. Demographic & Geographic Attributes
    gender,
    age,
    age_group,
    city,
    state,
    pincode_prefix,

    -- 3. Segmentation & Behavioral Attributes
    customer_segment,
    loyalty_tier,
    customer_status,
    preferred_device,
    preferred_payment_method,
    acquisition_channel,

    -- 4. Dates & Tenure
    customer_signup_date,
    last_order_date,
    DATEDIFF(CURRENT_DATE(), customer_signup_date) AS customer_tenure_days,
    customer_updated_at,

    -- 5. Source Profile Snapshot Metrics
    total_orders AS profile_total_orders,
    total_spend AS profile_total_spend,
    average_order_value AS profile_avg_order_value

FROM customers
  