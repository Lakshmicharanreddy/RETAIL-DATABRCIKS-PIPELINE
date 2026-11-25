-- back compat for old kwarg name
  
  
  
  
  
  
      
          
          
      
  

    merge
    into
        `retailflow_dev`.`analytics_marts`.`fct_customer_reviews` as DBT_INTERNAL_DEST
    using
        `fct_customer_reviews__dbt_tmp` as DBT_INTERNAL_SOURCE
    on
        
              DBT_INTERNAL_SOURCE.`review_id` <=> DBT_INTERNAL_DEST.`review_id`
          
    when matched
        then update set
            `review_id` = DBT_INTERNAL_SOURCE.`review_id`, `order_id` = DBT_INTERNAL_SOURCE.`order_id`, `customer_id` = DBT_INTERNAL_SOURCE.`customer_id`, `product_id` = DBT_INTERNAL_SOURCE.`product_id`, `campaign_id` = DBT_INTERNAL_SOURCE.`campaign_id`, `review_date` = DBT_INTERNAL_SOURCE.`review_date`, `order_date` = DBT_INTERNAL_SOURCE.`order_date`, `review_updated_at` = DBT_INTERNAL_SOURCE.`review_updated_at`, `order_updated_at` = DBT_INTERNAL_SOURCE.`order_updated_at`, `product_updated_at` = DBT_INTERNAL_SOURCE.`product_updated_at`, `effective_updated_at` = DBT_INTERNAL_SOURCE.`effective_updated_at`, `review_sentiment` = DBT_INTERNAL_SOURCE.`review_sentiment`, `verified_purchase` = DBT_INTERNAL_SOURCE.`verified_purchase`, `order_status` = DBT_INTERNAL_SOURCE.`order_status`, `marketing_channel` = DBT_INTERNAL_SOURCE.`marketing_channel`, `rating` = DBT_INTERNAL_SOURCE.`rating`
    when not matched
        then insert
            (`review_id`, `order_id`, `customer_id`, `product_id`, `campaign_id`, `review_date`, `order_date`, `review_updated_at`, `order_updated_at`, `product_updated_at`, `effective_updated_at`, `review_sentiment`, `verified_purchase`, `order_status`, `marketing_channel`, `rating`) VALUES (DBT_INTERNAL_SOURCE.`review_id`, DBT_INTERNAL_SOURCE.`order_id`, DBT_INTERNAL_SOURCE.`customer_id`, DBT_INTERNAL_SOURCE.`product_id`, DBT_INTERNAL_SOURCE.`campaign_id`, DBT_INTERNAL_SOURCE.`review_date`, DBT_INTERNAL_SOURCE.`order_date`, DBT_INTERNAL_SOURCE.`review_updated_at`, DBT_INTERNAL_SOURCE.`order_updated_at`, DBT_INTERNAL_SOURCE.`product_updated_at`, DBT_INTERNAL_SOURCE.`effective_updated_at`, DBT_INTERNAL_SOURCE.`review_sentiment`, DBT_INTERNAL_SOURCE.`verified_purchase`, DBT_INTERNAL_SOURCE.`order_status`, DBT_INTERNAL_SOURCE.`marketing_channel`, DBT_INTERNAL_SOURCE.`rating`)
