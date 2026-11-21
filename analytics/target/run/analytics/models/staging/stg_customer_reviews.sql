
  
  
  
  create or replace view `retailflow_dev`.`analytics`.`stg_customer_reviews`
  
  as (
    -- CUSTOMER REVIEWS STAGING MODEL

SELECT
    review_id,
    order_id,
    customer_id,
    product_id,
    review_date,
    rating,
    TRIM(review_sentiment) AS review_sentiment,
    verified_purchase
    
FROM `retailflow_dev`.`raw`.`customer_reviews`
  )
