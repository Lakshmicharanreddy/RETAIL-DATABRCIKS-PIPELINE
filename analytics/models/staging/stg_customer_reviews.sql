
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
    
FROM {{ source('retailflow_raw', 'customer_reviews') }};