
SELECT
    r.return_id,
    r.order_id,
    r.product_id
FROM `retailflow_dev`.`analytics`.`stg_returns` r
LEFT JOIN `retailflow_dev`.`analytics`.`stg_order_items` oi
    ON r.order_id = oi.order_id
    AND r.product_id = oi.product_id
WHERE oi.order_id IS NULL