
SELECT
    (SELECT COUNT(*) FROM {{ ref('stg_returns') }}) AS stg_returns_count,
    COUNT(*) AS int_returns_count,
    COUNT(DISTINCT return_id) AS distinct_return_ids,
    COUNT(*) - COUNT(order_date) AS unmatched_orders,
    COUNT(*) - COUNT(customer_signup_date) AS unmatched_customers,
    COUNT(*) - COUNT(product_name) AS unmatched_products
FROM {{ ref('int_returns_enriched') }}
