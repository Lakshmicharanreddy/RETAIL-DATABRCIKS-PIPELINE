
SELECT
    r.return_id,
    r.order_id,
    r.customer_id AS return_customer_id,
    o.customer_id AS order_customer_id
FROM `retailflow_dev`.`analytics`.`stg_returns` r
INNER JOIN `retailflow_dev`.`analytics`.`stg_orders` o
    ON r.order_id = o.order_id
WHERE r.customer_id != o.customer_id
   OR r.customer_id IS NULL
   OR o.customer_id IS NULL