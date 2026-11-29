-- Scenarios: ACT, BUD, FC_6_6, FC_9_3
with source as (
    select * from {{ source('bronze', 'dim_scenario') }}
),
renamed as (
    select
        scenario_id,
        scenario_name,
        description                     as scenario_description,
        coverage                        as scenario_coverage,   -- period the scenario covers
        _ingested_at
    from source
)
select * from renamed