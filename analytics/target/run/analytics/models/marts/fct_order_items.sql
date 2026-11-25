-- back compat for old kwarg name
  
  
  
  
  
  
      
          
          
      
  

    merge
    into
        `retailflow_dev`.`analytics_marts`.`fct_order_items` as DBT_INTERNAL_DEST
    using
        `fct_order_items__dbt_tmp` as DBT_INTERNAL_SOURCE
    on
        
              DBT_INTERNAL_SOURCE.`order_item_id` <=> DBT_INTERNAL_DEST.`order_item_id`
          
    when matched
        then update set
            `order_item_id` = DBT_INTERNAL_SOURCE.`order_item_id`, `order_id` = DBT_INTERNAL_SOURCE.`order_id`, `product_id` = DBT_INTERNAL_SOURCE.`product_id`, `customer_id` = DBT_INTERNAL_SOURCE.`customer_id`, `campaign_id` = DBT_INTERNAL_SOURCE.`campaign_id`, `order_date` = DBT_INTERNAL_SOURCE.`order_date`, `order_time` = DBT_INTERNAL_SOURCE.`order_time`, `item_updated_at` = DBT_INTERNAL_SOURCE.`item_updated_at`, `order_updated_at` = DBT_INTERNAL_SOURCE.`order_updated_at`, `effective_updated_at` = DBT_INTERNAL_SOURCE.`effective_updated_at`, `order_status` = DBT_INTERNAL_SOURCE.`order_status`, `marketing_channel` = DBT_INTERNAL_SOURCE.`marketing_channel`, `shipping_method` = DBT_INTERNAL_SOURCE.`shipping_method`, `delivery_city` = DBT_INTERNAL_SOURCE.`delivery_city`, `delivery_state` = DBT_INTERNAL_SOURCE.`delivery_state`, `coupon_code` = DBT_INTERNAL_SOURCE.`coupon_code`, `quantity` = DBT_INTERNAL_SOURCE.`quantity`, `gross_item_amount` = DBT_INTERNAL_SOURCE.`gross_item_amount`, `estimated_item_discount_amount` = DBT_INTERNAL_SOURCE.`estimated_item_discount_amount`, `item_revenue` = DBT_INTERNAL_SOURCE.`item_revenue`, `item_cost` = DBT_INTERNAL_SOURCE.`item_cost`, `profit` = DBT_INTERNAL_SOURCE.`profit`, `unit_price` = DBT_INTERNAL_SOURCE.`unit_price`, `item_discount_percentage` = DBT_INTERNAL_SOURCE.`item_discount_percentage`, `order_discount_percentage` = DBT_INTERNAL_SOURCE.`order_discount_percentage`, `item_profit_margin_pct` = DBT_INTERNAL_SOURCE.`item_profit_margin_pct`
    when not matched
        then insert
            (`order_item_id`, `order_id`, `product_id`, `customer_id`, `campaign_id`, `order_date`, `order_time`, `item_updated_at`, `order_updated_at`, `effective_updated_at`, `order_status`, `marketing_channel`, `shipping_method`, `delivery_city`, `delivery_state`, `coupon_code`, `quantity`, `gross_item_amount`, `estimated_item_discount_amount`, `item_revenue`, `item_cost`, `profit`, `unit_price`, `item_discount_percentage`, `order_discount_percentage`, `item_profit_margin_pct`) VALUES (DBT_INTERNAL_SOURCE.`order_item_id`, DBT_INTERNAL_SOURCE.`order_id`, DBT_INTERNAL_SOURCE.`product_id`, DBT_INTERNAL_SOURCE.`customer_id`, DBT_INTERNAL_SOURCE.`campaign_id`, DBT_INTERNAL_SOURCE.`order_date`, DBT_INTERNAL_SOURCE.`order_time`, DBT_INTERNAL_SOURCE.`item_updated_at`, DBT_INTERNAL_SOURCE.`order_updated_at`, DBT_INTERNAL_SOURCE.`effective_updated_at`, DBT_INTERNAL_SOURCE.`order_status`, DBT_INTERNAL_SOURCE.`marketing_channel`, DBT_INTERNAL_SOURCE.`shipping_method`, DBT_INTERNAL_SOURCE.`delivery_city`, DBT_INTERNAL_SOURCE.`delivery_state`, DBT_INTERNAL_SOURCE.`coupon_code`, DBT_INTERNAL_SOURCE.`quantity`, DBT_INTERNAL_SOURCE.`gross_item_amount`, DBT_INTERNAL_SOURCE.`estimated_item_discount_amount`, DBT_INTERNAL_SOURCE.`item_revenue`, DBT_INTERNAL_SOURCE.`item_cost`, DBT_INTERNAL_SOURCE.`profit`, DBT_INTERNAL_SOURCE.`unit_price`, DBT_INTERNAL_SOURCE.`item_discount_percentage`, DBT_INTERNAL_SOURCE.`order_discount_percentage`, DBT_INTERNAL_SOURCE.`item_profit_margin_pct`)
