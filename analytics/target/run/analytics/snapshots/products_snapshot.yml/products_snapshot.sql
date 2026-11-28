
      merge into `retailflow_dev`.`analytics_snapshots`.`products_snapshot` as DBT_INTERNAL_DEST
        using `products_snapshot__dbt_tmp` as DBT_INTERNAL_SOURCE
    on DBT_INTERNAL_SOURCE.`dbt_scd_id` = DBT_INTERNAL_DEST.`dbt_scd_id`
    when matched
        and DBT_INTERNAL_DEST.`dbt_valid_to` is null
        and DBT_INTERNAL_SOURCE.`dbt_change_type` in ('update', 'delete')
        then update
        set `dbt_valid_to` = DBT_INTERNAL_SOURCE.`dbt_valid_to`

    when not matched
        and DBT_INTERNAL_SOURCE.`dbt_change_type` = 'insert'
        then insert (`product_id`, `product_name`, `category`, `subcategory`, `brand`, `price`, `cost_price`, `discount_range`, `rating_average`, `rating_count`, `stock_quantity`, `product_launch_date`, `product_type`, `return_rate_baseline`, `product_updated_at`, `_record_hash`, `_batch_id`, `_ingested_at`, `_source_file`, `dbt_updated_at`, `dbt_valid_from`, `dbt_valid_to`, `dbt_scd_id`)
        values (`product_id`, `product_name`, `category`, `subcategory`, `brand`, `price`, `cost_price`, `discount_range`, `rating_average`, `rating_count`, `stock_quantity`, `product_launch_date`, `product_type`, `return_rate_baseline`, `product_updated_at`, `_record_hash`, `_batch_id`, `_ingested_at`, `_source_file`, `dbt_updated_at`, `dbt_valid_from`, `dbt_valid_to`, `dbt_scd_id`)
    ;

  