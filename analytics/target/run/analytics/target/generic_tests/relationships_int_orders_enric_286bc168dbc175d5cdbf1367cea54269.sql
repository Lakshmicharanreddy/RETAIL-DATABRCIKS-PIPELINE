
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select payment_id as from_field
    from `retailflow_dev`.`analytics_intermediate`.`int_orders_enriched`
    where payment_id is not null
),

parent as (
    select payment_id as to_field
    from `retailflow_dev`.`analytics_staging`.`stg_payments`
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test