
  
    
        create or replace table `retailflow_dev`.`analytics_staging`.`stg_marketing_campaigns`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      -- MARKETING CAMPAIGNS STAGING MODEL

SELECT
    campaign_id,
    TRIM(campaign_name) AS campaign_name,
    TRIM(channel) AS channel,
    campaign_start_date,
    campaign_end_date,
    TRIM(campaign_type) AS campaign_type,
    TRIM(target_segment) AS target_segment,
    discount_percentage,
    conversions,
    revenue_generated,
    impressions,
    clicks,
    campaign_cost,
    roi,
    campaign_updated_at, 
    _record_hash,
    _batch_id,
    _ingested_at,
    _source_file



FROM `retailflow_dev`.`raw`.`marketing_campaigns`
  