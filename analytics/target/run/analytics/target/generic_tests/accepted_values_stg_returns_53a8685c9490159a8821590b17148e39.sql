
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        return_reason as value_field,
        count(*) as n_records

    from `retailflow_dev`.`analytics_staging`.`stg_returns`
    group by return_reason

)

select *
from all_values
where value_field not in (
    'Changed mind','Product damaged','Wrong product','Quality issue','Late delivery','Size issue','Product not as expected','Other'
)



  
  
      
    ) dbt_internal_test