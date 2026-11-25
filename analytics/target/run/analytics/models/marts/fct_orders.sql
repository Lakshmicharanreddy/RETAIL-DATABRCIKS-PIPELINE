-- back compat for old kwarg name
  
  
  
  
  
  
      
          
          
      
  

    merge
    into
        `retailflow_dev`.`analytics_marts`.`fct_orders` as DBT_INTERNAL_DEST
    using
        `fct_orders__dbt_tmp` as DBT_INTERNAL_SOURCE
    on
        
              DBT_INTERNAL_SOURCE.`order_id` <=> DBT_INTERNAL_DEST.`order_id`
          
    when matched
        then update set
            `order_id` = DBT_INTERNAL_SOURCE.`order_id`, `customer_id` = DBT_INTERNAL_SOURCE.`customer_id`, `campaign_id` = DBT_INTERNAL_SOURCE.`campaign_id`, `payment_id` = DBT_INTERNAL_SOURCE.`payment_id`, `shipment_id` = DBT_INTERNAL_SOURCE.`shipment_id`, `order_date` = DBT_INTERNAL_SOURCE.`order_date`, `order_time` = DBT_INTERNAL_SOURCE.`order_time`, `order_updated_at` = DBT_INTERNAL_SOURCE.`order_updated_at`, `payment_updated_at` = DBT_INTERNAL_SOURCE.`payment_updated_at`, `shipment_updated_at` = DBT_INTERNAL_SOURCE.`shipment_updated_at`, `effective_updated_at` = DBT_INTERNAL_SOURCE.`effective_updated_at`, `payment_date` = DBT_INTERNAL_SOURCE.`payment_date`, `dispatch_date` = DBT_INTERNAL_SOURCE.`dispatch_date`, `expected_delivery_date` = DBT_INTERNAL_SOURCE.`expected_delivery_date`, `actual_delivery_date` = DBT_INTERNAL_SOURCE.`actual_delivery_date`, `order_status` = DBT_INTERNAL_SOURCE.`order_status`, `marketing_channel` = DBT_INTERNAL_SOURCE.`marketing_channel`, `shipping_method` = DBT_INTERNAL_SOURCE.`shipping_method`, `delivery_city` = DBT_INTERNAL_SOURCE.`delivery_city`, `delivery_state` = DBT_INTERNAL_SOURCE.`delivery_state`, `coupon_code` = DBT_INTERNAL_SOURCE.`coupon_code`, `payment_method` = DBT_INTERNAL_SOURCE.`payment_method`, `payment_status` = DBT_INTERNAL_SOURCE.`payment_status`, `delivery_status` = DBT_INTERNAL_SOURCE.`delivery_status`, `delayed_flag` = DBT_INTERNAL_SOURCE.`delayed_flag`, `subtotal` = DBT_INTERNAL_SOURCE.`subtotal`, `estimated_discount_amount` = DBT_INTERNAL_SOURCE.`estimated_discount_amount`, `shipping_fee` = DBT_INTERNAL_SOURCE.`shipping_fee`, `tax_amount` = DBT_INTERNAL_SOURCE.`tax_amount`, `final_amount` = DBT_INTERNAL_SOURCE.`final_amount`, `amount_paid` = DBT_INTERNAL_SOURCE.`amount_paid`, `transaction_fee` = DBT_INTERNAL_SOURCE.`transaction_fee`, `payment_refund_amount` = DBT_INTERNAL_SOURCE.`payment_refund_amount`, `net_payment_collected` = DBT_INTERNAL_SOURCE.`net_payment_collected`, `net_order_amount_after_payment_refunds` = DBT_INTERNAL_SOURCE.`net_order_amount_after_payment_refunds`, `order_discount_percentage` = DBT_INTERNAL_SOURCE.`order_discount_percentage`, `delivery_days` = DBT_INTERNAL_SOURCE.`delivery_days`
    when not matched
        then insert
            (`order_id`, `customer_id`, `campaign_id`, `payment_id`, `shipment_id`, `order_date`, `order_time`, `order_updated_at`, `payment_updated_at`, `shipment_updated_at`, `effective_updated_at`, `payment_date`, `dispatch_date`, `expected_delivery_date`, `actual_delivery_date`, `order_status`, `marketing_channel`, `shipping_method`, `delivery_city`, `delivery_state`, `coupon_code`, `payment_method`, `payment_status`, `delivery_status`, `delayed_flag`, `subtotal`, `estimated_discount_amount`, `shipping_fee`, `tax_amount`, `final_amount`, `amount_paid`, `transaction_fee`, `payment_refund_amount`, `net_payment_collected`, `net_order_amount_after_payment_refunds`, `order_discount_percentage`, `delivery_days`) VALUES (DBT_INTERNAL_SOURCE.`order_id`, DBT_INTERNAL_SOURCE.`customer_id`, DBT_INTERNAL_SOURCE.`campaign_id`, DBT_INTERNAL_SOURCE.`payment_id`, DBT_INTERNAL_SOURCE.`shipment_id`, DBT_INTERNAL_SOURCE.`order_date`, DBT_INTERNAL_SOURCE.`order_time`, DBT_INTERNAL_SOURCE.`order_updated_at`, DBT_INTERNAL_SOURCE.`payment_updated_at`, DBT_INTERNAL_SOURCE.`shipment_updated_at`, DBT_INTERNAL_SOURCE.`effective_updated_at`, DBT_INTERNAL_SOURCE.`payment_date`, DBT_INTERNAL_SOURCE.`dispatch_date`, DBT_INTERNAL_SOURCE.`expected_delivery_date`, DBT_INTERNAL_SOURCE.`actual_delivery_date`, DBT_INTERNAL_SOURCE.`order_status`, DBT_INTERNAL_SOURCE.`marketing_channel`, DBT_INTERNAL_SOURCE.`shipping_method`, DBT_INTERNAL_SOURCE.`delivery_city`, DBT_INTERNAL_SOURCE.`delivery_state`, DBT_INTERNAL_SOURCE.`coupon_code`, DBT_INTERNAL_SOURCE.`payment_method`, DBT_INTERNAL_SOURCE.`payment_status`, DBT_INTERNAL_SOURCE.`delivery_status`, DBT_INTERNAL_SOURCE.`delayed_flag`, DBT_INTERNAL_SOURCE.`subtotal`, DBT_INTERNAL_SOURCE.`estimated_discount_amount`, DBT_INTERNAL_SOURCE.`shipping_fee`, DBT_INTERNAL_SOURCE.`tax_amount`, DBT_INTERNAL_SOURCE.`final_amount`, DBT_INTERNAL_SOURCE.`amount_paid`, DBT_INTERNAL_SOURCE.`transaction_fee`, DBT_INTERNAL_SOURCE.`payment_refund_amount`, DBT_INTERNAL_SOURCE.`net_payment_collected`, DBT_INTERNAL_SOURCE.`net_order_amount_after_payment_refunds`, DBT_INTERNAL_SOURCE.`order_discount_percentage`, DBT_INTERNAL_SOURCE.`delivery_days`)
