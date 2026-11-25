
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
    profit,
    item_updated_at, 
    _record_hash,
    _batch_id,
    _ingested_at,
    _source_file




FROM {{ source('retailflow_raw','order_items') }}


















































































































