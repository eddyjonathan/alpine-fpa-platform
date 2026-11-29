-- Cost centres
with source as (
    select * from {{ source('bronze', 'dim_department') }}
),
renamed as (
    select
        department_id,
        department_name,
        function_group,                 -- Commercial, Operations, Support (G&A)...
        _ingested_at
    from source
)
select * from renamed