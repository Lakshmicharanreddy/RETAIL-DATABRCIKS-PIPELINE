{{
    config(
        materialized='incremental',
        unique_key='order_item_id',
        incremental_strategy='merge',
        on_schema_change='sync_all_columns'
    )
}}

WITH order_items_enriched AS (
    SELECT * FROM {{ ref('int_order_items_enriched') }}
    {% if is_incremental() %}
        -- Catches item edits OR parent order status updates + late arrivals up to 3 days old
        WHERE effective_updated_at >= (
            SELECT COALESCE(DATEADD(day, -3, MAX(effective_updated_at)), TIMESTAMP('1900-01-01 00:00:00'))
            FROM {{ this }}
        )
    {% endif %}
)

SELECT
    -- 1. Primary & Foreign Keys
    order_item_id,
    order_id,
    product_id,
    customer_id,
    campaign_id,

    -- 2. Dates & Timestamps
    order_date,
    order_time,
    item_updated_at,
    order_updated_at,
    effective_updated_at,

    -- 3. Order-Level Degenerate Dimensions
    order_status,
    marketing_channel,
    shipping_method,
    delivery_city,
    delivery_state,
    coupon_code,

    -- 4. Additive Line-Item Sales, Cost & Profitability Measures
    quantity,
    ROUND(quantity * unit_price, 2) AS gross_item_amount,
    ROUND((quantity * unit_price) - item_revenue, 2) AS estimated_item_discount_amount,
    item_revenue,
    item_cost,
    profit,

    -- 5. Non-Additive Unit & Rate Measures
    unit_price,
    item_discount_percentage,
    order_discount_percentage,
    ROUND((profit / NULLIF(item_revenue, 0)) * 100, 2) AS item_profit_margin_pct

FROM order_items_enriched
