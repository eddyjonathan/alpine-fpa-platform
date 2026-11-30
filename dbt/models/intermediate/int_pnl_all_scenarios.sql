with plan as (
    select * from {{ ref('stg_plan') }}
),

actuals as (
    select * from {{ ref('int_gl_actuals_monthly') }}
),

accounts as (
    select * from {{ ref('stg_account') }}
),

-- Stack actuals and plan: same 7 columns, same order on both sides
unioned as (

    select
        scenario_id,
        period_month,
        entity_id,
        account_id,
        department_id,
        product_line_id,
        amount_eur
    from actuals

    union all

    select
        scenario_id,
        period_month,
        entity_id,
        account_id,
        department_id,
        product_line_id,
        amount_eur
    from plan

),

-- Add the P&L sign from the chart of accounts.
-- Left join: rows with an unknown account are kept (pl_sign = null)
-- and caught by the not_null test, instead of disappearing silently.
final as (

    select
        u.scenario_id,
        u.period_month,
        u.entity_id,
        u.account_id,
        u.department_id,
        u.product_line_id,
        u.amount_eur,
        a.pl_sign,
        u.amount_eur * a.pl_sign    as signed_amount_eur
    from unioned as u
    left join accounts as a
        using (account_id)

)

select * from final