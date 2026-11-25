{{
    config(
        materialized='incremental',
        unique_key='return_id',
        incremental_strategy='merge',
        on_schema_change='sync_all_columns'
    )
}}

WITH returns_enriched AS (
    SELECT * FROM {{ ref('int_order_returns_enriched') }}
    {% if is_incremental() %}
        WHERE effective_updated_at >= (
            SELECT COALESCE(DATEADD(day, -3, MAX(effective_updated_at)), TIMESTAMP('1900-01-01 00:00:00'))
            FROM {{ this }}
        )
    {% endif %}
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
