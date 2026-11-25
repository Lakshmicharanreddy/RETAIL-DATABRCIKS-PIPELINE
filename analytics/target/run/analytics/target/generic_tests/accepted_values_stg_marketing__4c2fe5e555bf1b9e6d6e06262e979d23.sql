
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        campaign_type as value_field,
        count(*) as n_records

    from `retailflow_dev`.`analytics_staging`.`stg_marketing_campaigns`
    group by campaign_type

)

select *
from all_values
where value_field not in (
    'Loyalty Program','New Product Launch','Seasonal Sale','Festival Special','Flash Sale','Retargeting','Clearance Sale','Brand Awareness'
)



  
  
      
    ) dbt_internal_test