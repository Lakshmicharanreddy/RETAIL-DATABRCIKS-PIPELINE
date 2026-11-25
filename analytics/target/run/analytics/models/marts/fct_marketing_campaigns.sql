
  
    
        create or replace table `retailflow_dev`.`analytics_marts`.`fct_marketing_campaigns`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      WITH campaigns AS (
    SELECT * FROM `retailflow_dev`.`analytics_staging`.`stg_marketing_campaigns`
)

SELECT
    -- 1. Primary Key
    campaign_id,

    -- 2. Campaign Descriptive Attributes
    campaign_name,
    channel AS campaign_channel,
    campaign_type,
    target_segment AS campaign_target_segment,
    campaign_start_date,
    campaign_end_date,
    DATEDIFF(campaign_end_date, campaign_start_date) + 1 AS campaign_duration_days,
    campaign_updated_at,

    -- 3. Additive Campaign Performance Measures (Safe for SUM at campaign grain)
    impressions,
    clicks,
    conversions,
    campaign_cost,
    revenue_generated,
    ROUND(revenue_generated - campaign_cost, 2) AS net_campaign_contribution,

    -- 4. Non-Additive Rate & Ratio Metrics (Use AVG or weighted ratio — Never SUM)
    discount_percentage AS campaign_discount_percentage,
    roi AS reported_roi,
    ROUND((clicks / NULLIF(impressions, 0)) * 100, 2) AS click_through_rate_pct,
    ROUND((conversions / NULLIF(clicks, 0)) * 100, 2) AS click_to_conversion_rate_pct,
    ROUND(campaign_cost / NULLIF(conversions, 0), 2) AS cost_per_conversion

FROM campaigns
  