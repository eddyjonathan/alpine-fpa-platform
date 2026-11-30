-- Staging model for legal entities.
-- Rule of staging: 1 source table in, 1 clean table out.
-- Only renaming, type casting and light cleanup. No business logic, no joins.

with source as (

    -- Read the raw bronze table through the source() function
    select * from {{ source('bronze', 'dim_entity') }}

),

renamed as (

    select
        -- Keys
        entity_id,

        -- Descriptive attributes
        entity_name,
        country,
        city,
        currency                                   as currency_code,   -- clearer name
        is_headquarters,

        -- Rates: fixed precision instead of floating point
        cast(social_charge_rate as decimal(5,4))   as social_charge_rate,
        cast(corporate_tax_rate as decimal(5,4))   as corporate_tax_rate,

        -- Lineage: keep the load time, drop the file path (not needed downstream)
        ingested_at as _ingested_at

    from source

)

select * from renamed