-- created_at: 2026-11-28T04:37:17.196780200+00:00
-- finished_at: 2026-11-28T04:37:17.842130900+00:00
-- elapsed: 645ms
-- outcome: success
-- dialect: databricks
-- node_id: not available
-- query_id: 01f1eae5-6402-1941-a943-06e8eb04c156
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "invocation_id": "01a22071-6daf-7461-a0ca-36ed67e46320", "profile_name": "retailflow", "target_name": "dev"} */
SHOW SCHEMAS IN `retailflow_dev`;

-- created_at: 2026-11-28T04:37:17.871207700+00:00
-- finished_at: 2026-11-28T04:37:18.391278600+00:00
-- elapsed: 520ms
-- outcome: success
-- dialect: databricks
-- node_id: snapshot.analytics.products_snapshot
-- query_id: 01f1eae5-6469-1649-931c-31fe5980e14d
-- desc: get_relation > list_relations call

SELECT
    table_name,
    if(table_type IN ('EXTERNAL', 'MANAGED', 'MANAGED_SHALLOW_CLONE', 'EXTERNAL_SHALLOW_CLONE'), 'table', lower(table_type)) AS table_type,
    lower(data_source_format) AS file_format,
    table_schema,
    table_owner,
    table_catalog,
    if(
    table_type IN (
        'EXTERNAL',
        'MANAGED',
        'MANAGED_SHALLOW_CLONE',
        'EXTERNAL_SHALLOW_CLONE'
    ),
    lower(table_type),
    NULL
    ) AS databricks_table_type
FROM `system`.`information_schema`.`tables`
WHERE table_catalog = 'retailflow_dev'
    AND table_schema = 'analytics_snapshots';

-- created_at: 2026-11-28T04:37:18.405757300+00:00
-- finished_at: 2026-11-28T04:37:19.067167100+00:00
-- elapsed: 661ms
-- outcome: success
-- dialect: databricks
-- node_id: snapshot.analytics.products_snapshot
-- query_id: 01f1eae5-64bb-1245-93b4-4602c6c59961
-- desc: get_relation adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a22071-6daf-7461-a0ca-36ed67e46320", "node_id": "snapshot.analytics.products_snapshot", "profile_name": "retailflow", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `retailflow_dev`.`analytics_snapshots`.`products_snapshot` AS JSON;

-- created_at: 2026-11-28T04:37:19.102025100+00:00
-- finished_at: 2026-11-28T04:37:19.587363900+00:00
-- elapsed: 485ms
-- outcome: success
-- dialect: databricks
-- node_id: snapshot.analytics.products_snapshot
-- query_id: 01f1eae5-6525-14f7-a8cb-6ec156784f17
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a22071-6daf-7461-a0ca-36ed67e46320", "node_id": "snapshot.analytics.products_snapshot", "profile_name": "retailflow", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `retailflow_dev`.`analytics_snapshots`.`products_snapshot` AS JSON;

-- created_at: 2026-11-28T04:37:19.607637400+00:00
-- finished_at: 2026-11-28T04:37:20.319075200+00:00
-- elapsed: 711ms
-- outcome: success
-- dialect: databricks
-- node_id: snapshot.analytics.products_snapshot
-- query_id: 01f1eae5-6572-1ad4-8298-ca3d4c5fdf4f
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a22071-6daf-7461-a0ca-36ed67e46320", "node_id": "snapshot.analytics.products_snapshot", "profile_name": "retailflow", "target_name": "dev"} */
create or replace temporary view `products_snapshot__dbt_tmp` as
      
    
    with snapshot_query as (

        select * from `retailflow_dev`.`analytics_staging`.`stg_products`

    ),

    snapshotted_data as (

        select *, 
    
        product_id as dbt_unique_key
    

        from `retailflow_dev`.`analytics_snapshots`.`products_snapshot`
        where
            
                dbt_valid_to is null
            

    ),

    insertions_source_data as (

        select *, 
    
        product_id as dbt_unique_key
    
,
            product_updated_at as dbt_updated_at,
            product_updated_at as dbt_valid_from,
            
  
  coalesce(nullif(product_updated_at, product_updated_at), null)
  as dbt_valid_to
,
            md5(coalesce(cast(product_id as string ), '')
         || '|' || coalesce(cast(product_updated_at as string ), '')
        ) as dbt_scd_id

        from snapshot_query
    ),

    updates_source_data as (

        select *, 
    
        product_id as dbt_unique_key
    
,
            product_updated_at as dbt_updated_at,
            product_updated_at as dbt_valid_from,
            product_updated_at as dbt_valid_to

        from snapshot_query
    ),

    insertions as (

        select
            'insert' as dbt_change_type,
            source_data.*

        from insertions_source_data as source_data
        left outer join snapshotted_data
            on 
    
        snapshotted_data.dbt_unique_key = source_data.dbt_unique_key
    

            where 
    
        snapshotted_data.dbt_unique_key is null
    

            or (
    
        snapshotted_data.dbt_unique_key is not null
    
 and (
                (snapshotted_data.dbt_valid_from < source_data.product_updated_at)
            )

        )

    ),

    updates as (

        select
            'update' as dbt_change_type,
            source_data.*,
            snapshotted_data.dbt_scd_id

        from updates_source_data as source_data
        join snapshotted_data
            on 
    
        snapshotted_data.dbt_unique_key = source_data.dbt_unique_key
    

        where (
            (snapshotted_data.dbt_valid_from < source_data.product_updated_at)
        )
    )

    select * from insertions
    union all
    select * from updates;

-- created_at: 2026-11-28T04:37:20.329602+00:00
-- finished_at: 2026-11-28T04:37:20.704991200+00:00
-- elapsed: 375ms
-- outcome: success
-- dialect: databricks
-- node_id: snapshot.analytics.products_snapshot
-- query_id: 01f1eae5-65e0-1ad2-9b7c-e6e022013e2c
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a22071-6daf-7461-a0ca-36ed67e46320", "node_id": "snapshot.analytics.products_snapshot", "profile_name": "retailflow", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `products_snapshot__dbt_tmp` AS JSON;

-- created_at: 2026-11-28T04:37:20.714935600+00:00
-- finished_at: 2026-11-28T04:37:21.343421+00:00
-- elapsed: 628ms
-- outcome: success
-- dialect: databricks
-- node_id: snapshot.analytics.products_snapshot
-- query_id: 01f1eae5-661b-1c14-baea-97e628f89226
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a22071-6daf-7461-a0ca-36ed67e46320", "node_id": "snapshot.analytics.products_snapshot", "profile_name": "retailflow", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `retailflow_dev`.`analytics_snapshots`.`products_snapshot` AS JSON;

-- created_at: 2026-11-28T04:37:21.357330600+00:00
-- finished_at: 2026-11-28T04:37:21.716387500+00:00
-- elapsed: 359ms
-- outcome: success
-- dialect: databricks
-- node_id: snapshot.analytics.products_snapshot
-- query_id: 01f1eae5-667d-11dd-9d8b-f91270683af0
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a22071-6daf-7461-a0ca-36ed67e46320", "node_id": "snapshot.analytics.products_snapshot", "profile_name": "retailflow", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `products_snapshot__dbt_tmp` AS JSON;

-- created_at: 2026-11-28T04:37:21.722791+00:00
-- finished_at: 2026-11-28T04:37:22.268524600+00:00
-- elapsed: 545ms
-- outcome: success
-- dialect: databricks
-- node_id: snapshot.analytics.products_snapshot
-- query_id: 01f1eae5-66b4-1cc7-8465-98ac98550659
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a22071-6daf-7461-a0ca-36ed67e46320", "node_id": "snapshot.analytics.products_snapshot", "profile_name": "retailflow", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `retailflow_dev`.`analytics_snapshots`.`products_snapshot` AS JSON;

-- created_at: 2026-11-28T04:37:22.284027+00:00
-- finished_at: 2026-11-28T04:37:22.638054400+00:00
-- elapsed: 354ms
-- outcome: success
-- dialect: databricks
-- node_id: snapshot.analytics.products_snapshot
-- query_id: 01f1eae5-670a-1ce9-b1e7-3f3b9a73d92b
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a22071-6daf-7461-a0ca-36ed67e46320", "node_id": "snapshot.analytics.products_snapshot", "profile_name": "retailflow", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `products_snapshot__dbt_tmp` AS JSON;

-- created_at: 2026-11-28T04:37:22.646049100+00:00
-- finished_at: 2026-11-28T04:37:23.394658600+00:00
-- elapsed: 748ms
-- outcome: success
-- dialect: databricks
-- node_id: snapshot.analytics.products_snapshot
-- query_id: 01f1eae5-6741-1a29-873e-c7e6894d466e
-- desc: get_column_schema_from_query adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a22071-6daf-7461-a0ca-36ed67e46320", "node_id": "snapshot.analytics.products_snapshot", "profile_name": "retailflow", "target_name": "dev"} */
select * from (
        
    
    with snapshot_query as (

        select * from `retailflow_dev`.`analytics_staging`.`stg_products`

    ),

    snapshotted_data as (

        select *, 
    
        product_id as dbt_unique_key
    

        from `retailflow_dev`.`analytics_snapshots`.`products_snapshot`
        where
            
                dbt_valid_to is null
            

    ),

    insertions_source_data as (

        select *, 
    
        product_id as dbt_unique_key
    
,
            product_updated_at as dbt_updated_at,
            product_updated_at as dbt_valid_from,
            
  
  coalesce(nullif(product_updated_at, product_updated_at), null)
  as dbt_valid_to
,
            md5(coalesce(cast(product_id as string ), '')
         || '|' || coalesce(cast(product_updated_at as string ), '')
        ) as dbt_scd_id

        from snapshot_query
    ),

    updates_source_data as (

        select *, 
    
        product_id as dbt_unique_key
    
,
            product_updated_at as dbt_updated_at,
            product_updated_at as dbt_valid_from,
            product_updated_at as dbt_valid_to

        from snapshot_query
    ),

    insertions as (

        select
            'insert' as dbt_change_type,
            source_data.*

        from insertions_source_data as source_data
        left outer join snapshotted_data
            on 
    
        snapshotted_data.dbt_unique_key = source_data.dbt_unique_key
    

            where 
    
        snapshotted_data.dbt_unique_key is null
    

            or (
    
        snapshotted_data.dbt_unique_key is not null
    
 and (
                (snapshotted_data.dbt_valid_from < source_data.product_updated_at)
            )

        )

    ),

    updates as (

        select
            'update' as dbt_change_type,
            source_data.*,
            snapshotted_data.dbt_scd_id

        from updates_source_data as source_data
        join snapshotted_data
            on 
    
        snapshotted_data.dbt_unique_key = source_data.dbt_unique_key
    

        where (
            (snapshotted_data.dbt_valid_from < source_data.product_updated_at)
        )
    )

    select * from insertions
    union all
    select * from updates

    ) as __dbt_sbq
    where false
    limit 0;

-- created_at: 2026-11-28T04:37:23.406283300+00:00
-- finished_at: 2026-11-28T04:37:23.749135300+00:00
-- elapsed: 342ms
-- outcome: success
-- dialect: databricks
-- node_id: snapshot.analytics.products_snapshot
-- query_id: 01f1eae5-67b5-1c92-b0e5-5c2bb932d0ca
-- desc: get_column_schema_from_query adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a22071-6daf-7461-a0ca-36ed67e46320", "node_id": "snapshot.analytics.products_snapshot", "profile_name": "retailflow", "target_name": "dev"} */
select * from (
        select 
    current_timestamp()
 as dbt_snapshot_time
    ) as __dbt_sbq
    where false
    limit 0;

-- created_at: 2026-11-28T04:37:23.758311400+00:00
-- finished_at: 2026-11-28T04:37:27.692950800+00:00
-- elapsed: 3.9s
-- outcome: success
-- dialect: databricks
-- node_id: snapshot.analytics.products_snapshot
-- query_id: 01f1eae5-67eb-1963-8d25-2ae01d959115
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a22071-6daf-7461-a0ca-36ed67e46320", "node_id": "snapshot.analytics.products_snapshot", "profile_name": "retailflow", "target_name": "dev"} */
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

-- created_at: 2026-11-28T04:37:27.724713400+00:00
-- finished_at: 2026-11-28T04:37:28.085836900+00:00
-- elapsed: 361ms
-- outcome: success
-- dialect: databricks
-- node_id: snapshot.analytics.products_snapshot
-- query_id: 01f1eae5-6a49-1386-9ab1-1e90c59bb2de
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a22071-6daf-7461-a0ca-36ed67e46320", "node_id": "snapshot.analytics.products_snapshot", "profile_name": "retailflow", "target_name": "dev"} */
DROP VIEW IF EXISTS `products_snapshot__dbt_tmp`;

