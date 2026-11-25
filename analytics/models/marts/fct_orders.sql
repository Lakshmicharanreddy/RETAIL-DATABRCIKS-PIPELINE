{{
    config(
        materialized='incremental',
        unique_key='order_id',
        incremental_strategy='merge',
        on_schema_change='sync_all_columns'
    )
}}

WITH orders_enriched AS (
    SELECT * FROM {{ ref('int_orders_enriched') }}
    {% if is_incremental() %}
        -- Catches updates in orders, payments, or shipments + late arrivals up to 3 days old
        WHERE effective_updated_at >= (
            SELECT COALESCE(DATEADD(day, -3, MAX(effective_updated_at)), TIMESTAMP('1900-01-01 00:00:00'))
            FROM {{ this }}
        )
    {% endif %}
)

SELECT
    -- 1. Primary & Foreign Keys
    order_id,
    customer_id,
    campaign_id,
    payment_id,
    shipment_id,

    -- 2. Dates & Timestamps
    order_date,
    order_time,
    order_updated_at,
    payment_updated_at,
    shipment_updated_at,
    effective_updated_at,
    payment_date,
    dispatch_date,
    expected_delivery_date,
    actual_delivery_date,

    -- 3. Order-Level Degenerate Dimensions
    order_status,
    marketing_channel,
    shipping_method,
    delivery_city,
    delivery_state,
    coupon_code,
    payment_method,
    payment_status,
    delivery_status,
    delayed_flag,

    -- 4. Additive Billed Order Measures
    subtotal,
    ROUND(subtotal * (order_discount_percentage / 100.0), 2) AS estimated_discount_amount,
    shipping_fee,
    tax_amount,
    final_amount,

    -- 5. Additive Payment & Order-Level Refund Measures
    amount_paid,
    transaction_fee,
    refund_amount AS payment_refund_amount,
    ROUND(amount_paid - refund_amount, 2) AS net_payment_collected,
    ROUND(final_amount - refund_amount, 2) AS net_order_amount_after_payment_refunds,

    -- 6. Non-Additive Measures
    order_discount_percentage,
    delivery_days

FROM orders_enriched
