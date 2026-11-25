-- created_at: 2026-11-25T04:26:38.481669800+00:00
-- finished_at: 2026-11-25T04:26:39.144715+00:00
-- elapsed: 663ms
-- outcome: success
-- dialect: databricks
-- node_id: not available
-- query_id: not available
-- desc: dbt run query

  
  WITH MARTS_MODEL AS (

    SELECT COUNT(*) AS MARTS_COUNT,
           COUNT(DISTINCT customer_id) AS DISTINCT_CAMPAIGN_COUNT

    FROM `retailflow_dev`.`analytics_marts`.`dim_customers`
)
,STAGING_MODEL AS (

    SELECT COUNT(*) AS STAGING_COUNT,
           COUNT(DISTINCT product_id) AS DISTINCT_CAMPAIGN_COUNT

    FROM `retailflow_dev`.`analytics_marts`.`dim_products`
)

SELECT MM.*,
       SM.*


FROM MARTS_MODEL AS MM,STAGING_MODEL AS SM
  
  limit 10
;

