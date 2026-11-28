
      merge into `retailflow_dev`.`analytics_snapshots`.`customers_snapshot` as DBT_INTERNAL_DEST
        using `customers_snapshot__dbt_tmp` as DBT_INTERNAL_SOURCE
    on DBT_INTERNAL_SOURCE.`dbt_scd_id` = DBT_INTERNAL_DEST.`dbt_scd_id`
    when matched
        and DBT_INTERNAL_DEST.`dbt_valid_to` is null
        and DBT_INTERNAL_SOURCE.`dbt_change_type` in ('update', 'delete')
        then update
        set `dbt_valid_to` = DBT_INTERNAL_SOURCE.`dbt_valid_to`

    when not matched
        and DBT_INTERNAL_SOURCE.`dbt_change_type` = 'insert'
        then insert (`customer_id`, `customer_signup_date`, `gender`, `age`, `age_group`, `state`, `city`, `pincode_prefix`, `customer_segment`, `preferred_device`, `preferred_payment_method`, `acquisition_channel`, `total_orders`, `total_spend`, `last_order_date`, `average_order_value`, `customer_status`, `loyalty_tier`, `customer_updated_at`, `_record_hash`, `_batch_id`, `_ingested_at`, `_source_file`, `dbt_updated_at`, `dbt_valid_from`, `dbt_valid_to`, `dbt_scd_id`)
        values (`customer_id`, `customer_signup_date`, `gender`, `age`, `age_group`, `state`, `city`, `pincode_prefix`, `customer_segment`, `preferred_device`, `preferred_payment_method`, `acquisition_channel`, `total_orders`, `total_spend`, `last_order_date`, `average_order_value`, `customer_status`, `loyalty_tier`, `customer_updated_at`, `_record_hash`, `_batch_id`, `_ingested_at`, `_source_file`, `dbt_updated_at`, `dbt_valid_from`, `dbt_valid_to`, `dbt_scd_id`)
    ;

  