
  
  
  
  create or replace view `retailflow_dev`.`analytics`.`stg_returns`
  
  as (
    -- RETURNS STAGING MODEL

SELECT
    return_id,
    order_id,
    customer_id,
    product_id,
    return_date,
    TRIM(return_reason) AS return_reason,
    refund_amount,
    TRIM(return_status) AS return_status

FROM `retailflow_dev`.`raw`.`returns`
  )
