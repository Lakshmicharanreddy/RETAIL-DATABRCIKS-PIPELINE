
  
  
  
  create or replace view `retailflow_dev`.`analytics`.`checking_staging`
  
  as (
    SELECT
    order_id,
    COUNT(*) AS shipment_count
FROM `retailflow_dev`.`analytics`.`stg_shipments`
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY shipment_count DESC
  )
