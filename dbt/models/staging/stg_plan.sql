-- Budget and forecasts: one row per month x entity x account x department x product line
with source as (
    select * from {{ source('bronze', 'fact_plan') }}
),
renamed as (
    select
        scenario_id,                                    -- BUD, FC_6_6, FC_9_3
        cast(period as date)                as period_month,
        entity_id,
        cast(account_id as int)             as account_id,
        department_id,
        product_line_id,
        cast(amount_eur as decimal(18,2))   as amount_eur,
        _ingested_at
    from source
)
select * from renamed