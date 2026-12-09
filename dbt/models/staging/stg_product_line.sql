with source as (

    select * from {{ source('bronze', 'dim_product_line') }}

),

renamed as (

    select
        product_line_id,
        product_line_name,
        description as product_line_description,
        _ingested_at
    from source

),

-- DEMO ONLY: grab one row so we can add it a second time
dup as (

    select * from renamed
    limit 1

)

-- all rows + one repeated row -> product_line_id appears twice
-- union ALL keeps the duplicate (plain union would remove it)
select * from renamed
union all
select * from dup