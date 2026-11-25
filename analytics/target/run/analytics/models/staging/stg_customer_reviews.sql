
  
    
        create or replace table `retailflow_dev`.`analytics_staging`.`stg_customer_reviews`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      -- CUSTOMER REVIEWS STAGING MODEL

SELECT
    review_id,
    order_id,
    customer_id,
    product_id,
    review_date,
    rating,
    TRIM(review_sentiment) AS review_sentiment,
    verified_purchase,
    review_updated_at, 
    _record_hash,
    _batch_id,
    _ingested_at,
    _source_file
    
FROM `retailflow_dev`.`raw`.`customer_reviews`
  