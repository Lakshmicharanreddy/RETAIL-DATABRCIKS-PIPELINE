-- back compat for old kwarg name
  
  
  
  
  
  
      
          
          
      
  

    merge
    into
        `retailflow_dev`.`analytics_marts`.`fct_returns` as DBT_INTERNAL_DEST
    using
        `fct_returns__dbt_tmp` as DBT_INTERNAL_SOURCE
    on
        
              DBT_INTERNAL_SOURCE.`return_id` <=> DBT_INTERNAL_DEST.`return_id`
          
    when matched
        then update set
            `return_id` = DBT_INTERNAL_SOURCE.`return_id`, `order_id` = DBT_INTERNAL_SOURCE.`order_id`, `customer_id` = DBT_INTERNAL_SOURCE.`customer_id`, `product_id` = DBT_INTERNAL_SOURCE.`product_id`, `campaign_id` = DBT_INTERNAL_SOURCE.`campaign_id`, `return_date` = DBT_INTERNAL_SOURCE.`return_date`, `order_date` = DBT_INTERNAL_SOURCE.`order_date`, `return_updated_at` = DBT_INTERNAL_SOURCE.`return_updated_at`, `order_updated_at` = DBT_INTERNAL_SOURCE.`order_updated_at`, `product_updated_at` = DBT_INTERNAL_SOURCE.`product_updated_at`, `effective_updated_at` = DBT_INTERNAL_SOURCE.`effective_updated_at`, `return_reason` = DBT_INTERNAL_SOURCE.`return_reason`, `return_status` = DBT_INTERNAL_SOURCE.`return_status`, `order_status` = DBT_INTERNAL_SOURCE.`order_status`, `marketing_channel` = DBT_INTERNAL_SOURCE.`marketing_channel`, `shipping_method` = DBT_INTERNAL_SOURCE.`shipping_method`, `delivery_city` = DBT_INTERNAL_SOURCE.`delivery_city`, `delivery_state` = DBT_INTERNAL_SOURCE.`delivery_state`, `refund_amount` = DBT_INTERNAL_SOURCE.`refund_amount`
    when not matched
        then insert
            (`return_id`, `order_id`, `customer_id`, `product_id`, `campaign_id`, `return_date`, `order_date`, `return_updated_at`, `order_updated_at`, `product_updated_at`, `effective_updated_at`, `return_reason`, `return_status`, `order_status`, `marketing_channel`, `shipping_method`, `delivery_city`, `delivery_state`, `refund_amount`) VALUES (DBT_INTERNAL_SOURCE.`return_id`, DBT_INTERNAL_SOURCE.`order_id`, DBT_INTERNAL_SOURCE.`customer_id`, DBT_INTERNAL_SOURCE.`product_id`, DBT_INTERNAL_SOURCE.`campaign_id`, DBT_INTERNAL_SOURCE.`return_date`, DBT_INTERNAL_SOURCE.`order_date`, DBT_INTERNAL_SOURCE.`return_updated_at`, DBT_INTERNAL_SOURCE.`order_updated_at`, DBT_INTERNAL_SOURCE.`product_updated_at`, DBT_INTERNAL_SOURCE.`effective_updated_at`, DBT_INTERNAL_SOURCE.`return_reason`, DBT_INTERNAL_SOURCE.`return_status`, DBT_INTERNAL_SOURCE.`order_status`, DBT_INTERNAL_SOURCE.`marketing_channel`, DBT_INTERNAL_SOURCE.`shipping_method`, DBT_INTERNAL_SOURCE.`delivery_city`, DBT_INTERNAL_SOURCE.`delivery_state`, DBT_INTERNAL_SOURCE.`refund_amount`)
