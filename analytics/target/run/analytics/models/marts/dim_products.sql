
  
    
        create or replace table `retailflow_dev`.`analytics_marts`.`dim_products`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      WITH products AS (
    SELECT * FROM `retailflow_dev`.`analytics_staging`.`stg_products`
)

SELECT
    -- 1. Primary Key
    product_id,

    -- 2. Product Catalog Hierarchy
    product_name,
    category,
    subcategory,
    brand,
    product_type,

    -- 3. Catalog Pricing & Unit Economics 
    price AS catalog_price,
    cost_price AS catalog_cost_price,
    ROUND(price - cost_price, 2) AS catalog_unit_margin,
    ROUND(((price - cost_price) / NULLIF(price, 0)) * 100, 2) AS catalog_margin_pct,
    discount_range,

    -- 4. Ratings, Inventory & Baseline Attributes
    rating_average,
    rating_count,
    stock_quantity,
    return_rate_baseline,
    product_launch_date,
    product_updated_at

FROM products
  