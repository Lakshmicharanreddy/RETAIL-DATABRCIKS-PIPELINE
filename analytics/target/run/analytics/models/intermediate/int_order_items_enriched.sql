
  
  
  
  create or replace view `retailflow_dev`.`analytics`.`int_order_items_enriched`
  
  as (
    WITH order_items AS (

    SELECT *
    FROM `retailflow_dev`.`analytics`.`stg_order_items`

),

orders AS (

    SELECT *
    FROM `retailflow_dev`.`analytics`.`stg_orders`

),

products AS (

    SELECT *
    FROM `retailflow_dev`.`analytics`.`stg_products`

)

SELECT

    -- Item identifiers
    OI.order_item_id,
    OI.order_id,
    OI.product_id,

    -- Customer context
    O.customer_id,

    -- Order context
    O.order_date,
    O.order_time,
    O.order_status,
    O.shipping_method,
    O.delivery_city,
    O.delivery_state,
    O.coupon_code,
    O.marketing_channel,
    O.campaign_id,

    -- Item-level measures
    OI.quantity,
    OI.unit_price,
    OI.discount_percentage AS item_discount_percentage,
    OI.item_revenue,
    OI.item_cost,
    OI.profit,

    -- Order-level discount context
    O.discount_percentage AS order_discount_percentage,

    -- Product attributes
    P.product_name,
    P.category,
    P.subcategory,
    P.brand,
    P.price AS product_list_price,
    P.cost_price AS product_cost_price,
    P.discount_range,
    P.rating_average,
    P.rating_count,
    P.stock_quantity,
    P.product_launch_date,
    P.product_type,
    P.return_rate_baseline

FROM order_items OI

LEFT JOIN orders O
    ON OI.order_id = O.order_id

LEFT JOIN products P
    ON OI.product_id = P.product_id
  )
