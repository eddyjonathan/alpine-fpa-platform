with entity as (

    select * from {{ ref('stg_entity') }}

),

final as (

    select 
         entity_id,
         -- Descriptive attributes
         entity_name,
         country,
         city,
         currency_code,   -- clearer name
         is_headquarters
    from entity

)
select * from final