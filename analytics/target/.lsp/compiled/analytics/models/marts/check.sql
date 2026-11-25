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