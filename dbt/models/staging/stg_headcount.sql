-- Payroll drivers: FTEs and cost per FTE, per month x entity x department x scenario
with source as (
    select * from {{ source('bronze', 'fact_headcount') }}
),
renamed as (
    select
        scenario_id,                                        -- ACT or BUD
        cast(period as date)                                as period_month,
        entity_id,
        department_id,
        cast(headcount_fte as int)                          as headcount_fte,
        cast(avg_monthly_cost_per_fte_eur as decimal(18,2)) as avg_monthly_cost_per_fte_eur,
        _ingested_at
    from source
)
select * from renamed