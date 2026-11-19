
--PRODUCTS STAGING MODEL


SELECT
    product_id,
    product_name,
    category,
    subcategory,
    brand,
    price,
    cost_price,
    discount_range,
    rating_average,
    rating_count,
    stock_quantity,
    product_launch_date,
    product_type,
    return_rate_baseline

FROM {{ source('retailflow_raw', 'products') }};
