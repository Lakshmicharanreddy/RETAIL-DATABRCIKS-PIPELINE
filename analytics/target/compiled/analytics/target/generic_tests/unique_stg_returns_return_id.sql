
    
    

select
    return_id as unique_field,
    count(*) as n_records

from `retailflow_dev`.`analytics`.`stg_returns`
where return_id is not null
group by return_id
having count(*) > 1


