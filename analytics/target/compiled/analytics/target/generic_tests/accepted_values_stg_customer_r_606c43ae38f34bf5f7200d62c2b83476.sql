
    
    

with all_values as (

    select
        review_sentiment as value_field,
        count(*) as n_records

    from `retailflow_dev`.`analytics_staging`.`stg_customer_reviews`
    group by review_sentiment

)

select *
from all_values
where value_field not in (
    'Positive','Neutral','Negative'
)


