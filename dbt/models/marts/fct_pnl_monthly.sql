with all_scenario as (

    select * from {{ ref('int_pnl_all_scenarios') }}
),

final as (

    select 

        -- One-column fingerprint of the row's grain (6 columns → 1 hashed key)
        {{ dbt_utils.generate_surrogate_key([
            'scenario_id',
            'period_month',
            'entity_id',
            'account_id',
            'department_id',
            'product_line_id'
        ]) }}                               as pnl_key,

       scenario_id,
       period_month,
       entity_id,
       account_id,
       department_id,
       product_line_id,
       amount_eur,
       signed_amount_eur
    from all_scenario

)

select * from final