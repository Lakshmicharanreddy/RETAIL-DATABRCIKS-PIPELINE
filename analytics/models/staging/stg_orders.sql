{{ config(static_analysis='off') }}


--ORDERS STAGING MODEL

SELECT 
    order_id,
    customer_id,
    order_date,
    CAST(order_time AS STRING) AS order_time,
    TRIM(order_status) AS order_status,
    TRIM(shipping_method) AS shipping_method,
    TRIM(delivery_city) AS delivery_city,
    TRIM(delivery_state) AS delivery_state,
    coupon_code,
    discount_percentage,
    TRIM(marketing_channel) AS marketing_channel,
    subtotal,
    shipping_fee,
    tax_amount,
    final_amount,
    campaign_id


FROM {{ source('retailflow_raw','orders') }};

