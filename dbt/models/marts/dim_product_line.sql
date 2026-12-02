with product_line as (

    select * from {{ ref('stg_product_line') }}

),

final as (
   select 
        product_line_id,
        product_line_name,
        product_line_description
    from product_line
)

select * from final