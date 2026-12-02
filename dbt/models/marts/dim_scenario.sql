-- Scenarios: ACT, BUD, FC_6_6, FC_9_3
with scenario as (

    select * from {{ ref('stg_scenario') }}

),
final as (
    select
        scenario_id,
        scenario_name,
         scenario_description,
        scenario_coverage   -- period the scenario covers
    from scenario
)
select * from final