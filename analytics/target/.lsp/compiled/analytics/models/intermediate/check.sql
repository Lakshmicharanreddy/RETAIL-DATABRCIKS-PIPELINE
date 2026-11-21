SELECT
    COUNT(*) AS orders_without_campaigns
FROM `retailflow_dev`.`analytics`.`int_orders_enriched`
WHERE campaign_id IS NULL