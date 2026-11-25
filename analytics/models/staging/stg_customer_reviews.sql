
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
    
FROM {{ source('retailflow_raw', 'customer_reviews') }}


