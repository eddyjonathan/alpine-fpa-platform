with department as (
   
    select * from {{ ref('stg_department') }}

),

final as (

    select
        department_id,
        department_name,
        function_group                 -- Commercial, Operations, Support (G&A)...
    from department
    
)
select * from final