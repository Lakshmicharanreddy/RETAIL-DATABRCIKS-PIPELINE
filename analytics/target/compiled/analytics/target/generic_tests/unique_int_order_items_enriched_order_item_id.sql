
    
    

select
    order_item_id as unique_field,
    count(*) as n_records

from `retailflow_dev`.`analytics_intermediate`.`int_order_items_enriched`
where order_item_id is not null
group by order_item_id
having count(*) > 1


