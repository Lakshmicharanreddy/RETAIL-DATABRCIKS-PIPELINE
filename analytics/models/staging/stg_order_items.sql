
--ORDER ITEMS STAGING MODEL


SELECT 
    order_item_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    discount_percentage,
    item_revenue,
    item_cost,
    profit

FROM {{ source('retailflow_raw','order_items') }};
















































































































