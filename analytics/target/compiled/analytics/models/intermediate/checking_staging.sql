SELECT
    customer_id,
    COUNT(*) AS order_count
FROM `retailflow_dev`.`analytics`.`stg_orders`
GROUP BY customer_id
ORDER BY order_count DESC