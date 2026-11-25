
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        target_segment as value_field,
        count(*) as n_records

    from `retailflow_dev`.`analytics_staging`.`stg_marketing_campaigns`
    group by target_segment

)

select *
from all_values
where value_field not in (
    'Regular','All','Budget','Premium','New'
)



  
  
      
    ) dbt_internal_test