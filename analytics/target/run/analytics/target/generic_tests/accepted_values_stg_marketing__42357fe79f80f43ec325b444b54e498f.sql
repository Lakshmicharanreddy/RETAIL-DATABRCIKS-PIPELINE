
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        channel as value_field,
        count(*) as n_records

    from `retailflow_dev`.`analytics_staging`.`stg_marketing_campaigns`
    group by channel

)

select *
from all_values
where value_field not in (
    'Referral','Paid Search','Email Marketing','Influencer Marketing','Social Media - Instagram','Affiliate','SMS Marketing','Social Media - Facebook','Direct/App','Organic Search'
)



  
  
      
    ) dbt_internal_test