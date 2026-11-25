
    
    

select
    return_id as unique_field,
    count(*) as n_records

from `retailflow_dev`.`analytics_intermediate`.`int_order_returns_enriched`
where return_id is not null
group by return_id
having count(*) > 1


