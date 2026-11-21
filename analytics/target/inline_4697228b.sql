
SELECT
    r.return_id,
    r.order_id,
    r.product_id
FROM {{ ref('stg_returns') }} r
LEFT JOIN {{ ref('stg_order_items') }} oi
    ON r.order_id = oi.order_id
    AND r.product_id = oi.product_id
WHERE oi.order_id IS NULL
