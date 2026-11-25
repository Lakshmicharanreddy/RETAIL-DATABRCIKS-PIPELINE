
    
    

select
    order_id as unique_field,
    count(*) as n_records

from `retailflow_dev`.`analytics_intermediate`.`int_orders_enriched`
where order_id is not null
group by order_id
having count(*) > 1


