

WITH reviews_enriched AS (
    SELECT * FROM `retailflow_dev`.`analytics_intermediate`.`int_customer_reviews_enriched`
    
        WHERE effective_updated_at >= (
            SELECT COALESCE(DATEADD(day, -3, MAX(effective_updated_at)), TIMESTAMP('1900-01-01 00:00:00'))
            FROM `retailflow_dev`.`analytics_marts`.`fct_customer_reviews`
        )
    
)

SELECT
    -- 1. Primary & Foreign Keys (Star Schema Links)
    review_id,
    order_id,
    customer_id,
    product_id,
    campaign_id,

    -- 2. Dates & Business Watermark Timestamps
    review_date,
    order_date,
    review_updated_at,
    order_updated_at,
    product_updated_at,
    effective_updated_at,

    -- 3. Degenerate Dimensions (For Slicing & Filtering)
    review_sentiment,
    verified_purchase,
    order_status,
    marketing_channel,

    -- 4. Non-Additive Measure (Use AVG / Distribution counts only — Never SUM)
    rating

FROM reviews_enriched


