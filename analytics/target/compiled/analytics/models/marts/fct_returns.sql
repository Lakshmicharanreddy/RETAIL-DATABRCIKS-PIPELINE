

WITH returns_enriched AS (
    SELECT * FROM `retailflow_dev`.`analytics_intermediate`.`int_order_returns_enriched`
    
        WHERE effective_updated_at >= (
            SELECT COALESCE(DATEADD(day, -3, MAX(effective_updated_at)), TIMESTAMP('1900-01-01 00:00:00'))
            FROM `retailflow_dev`.`analytics_marts`.`fct_returns`
        )
    
)

SELECT
    -- 1. Primary & Foreign Keys (Star Schema Links)
    return_id,
    order_id,
    customer_id,
    product_id,
    campaign_id,

    -- 2. Dates & Business Watermark Timestamps
    return_date,
    order_date,
    return_updated_at,
    order_updated_at,
    product_updated_at,
    effective_updated_at,

    -- 3. Degenerate Dimensions (For Slicing & Filtering)
    return_reason,
    return_status,
    order_status,
    marketing_channel,
    shipping_method,
    delivery_city,
    delivery_state,

    -- 4. Additive Return Measure (Safe for SUM)
    refund_amount

FROM returns_enriched