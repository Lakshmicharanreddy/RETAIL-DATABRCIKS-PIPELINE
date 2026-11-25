
    
    

select
    payment_id as unique_field,
    count(*) as n_records

from `retailflow_dev`.`analytics_staging`.`stg_payments`
where payment_id is not null
group by payment_id
having count(*) > 1


