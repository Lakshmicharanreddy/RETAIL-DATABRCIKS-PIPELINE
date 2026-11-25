
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        return_status as value_field,
        count(*) as n_records

    from `retailflow_dev`.`analytics_staging`.`stg_returns`
    group by return_status

)

select *
from all_values
where value_field not in (
    'Refund Completed','Pending','Approved','Rejected'
)



  
  
      
    ) dbt_internal_test