with source as (

select * from {{ source('bronze','dim_product_line') }}

),

renamed as (

select
    product_line_id,
    product_line_name,
    description as product_line_description,
    _ingested_at
from source
)
select * from renamed

