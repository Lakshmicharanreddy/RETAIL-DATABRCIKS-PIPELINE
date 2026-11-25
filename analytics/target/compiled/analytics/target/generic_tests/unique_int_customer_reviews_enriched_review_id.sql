
    
    

select
    review_id as unique_field,
    count(*) as n_records

from `retailflow_dev`.`analytics_intermediate`.`int_customer_reviews_enriched`
where review_id is not null
group by review_id
having count(*) > 1


