
  
  
  
  create or replace view `retailflow_dev`.`analytics`.`stg_products`
  
  as (
    --PRODUCTS STAGING MODEL


SELECT
    product_id,
    product_name,
    category,
    subcategory,
    brand,
    price,
    cost_price,
    discount_range,
    rating_average,
    rating_count,
    stock_quantity,
    product_launch_date,
    product_type,
    return_rate_baseline

FROM `retailflow_dev`.`raw`.`products`
  )
