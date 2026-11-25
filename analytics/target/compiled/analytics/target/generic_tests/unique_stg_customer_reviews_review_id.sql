
    
    

select
    review_id as unique_field,
    count(*) as n_records

from `retailflow_dev`.`analytics_staging`.`stg_customer_reviews`
where review_id is not null
group by review_id
having count(*) > 1


