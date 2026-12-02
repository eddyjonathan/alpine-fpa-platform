-- Reconciliation: product revenue in the P&L (account 4000, actuals)
-- must equal gross revenue from the sales volume data (units x price),
-- for every month, entity and product line.
-- Returns the rows that DON'T match -> the test fails if any row comes back.

with pnl_revenue as (

    -- Product revenue from the general ledger, at month x entity x product line
    select
        period_month,
        entity_id,
        product_line_id,
        sum(amount_eur)             as revenue_from_gl
    from {{ ref('fct_pnl_monthly') }}
    where scenario_id = 'ACT'
      and account_id  = 4000        -- Product Revenue
    group by period_month, entity_id, product_line_id

),

sales_revenue as (

    -- Same figure computed from the drivers: units sold x average price
    select
        period_month,
        entity_id,
        product_line_id,
        gross_revenue_eur           as revenue_from_sales
    from {{ ref('stg_sales_volume') }}
    where scenario_id = 'ACT'

)

-- Full outer join: catches mismatched amounts AND rows missing on either side
select
    coalesce(p.period_month, s.period_month)         as period_month,
    coalesce(p.entity_id, s.entity_id)               as entity_id,
    coalesce(p.product_line_id, s.product_line_id)   as product_line_id,
    p.revenue_from_gl,
    s.revenue_from_sales
from pnl_revenue as p
full outer join sales_revenue as s
    on  p.period_month    = s.period_month
    and p.entity_id       = s.entity_id
    and p.product_line_id = s.product_line_id
where p.revenue_from_gl is null                                  -- in sales data but not in GL
   or s.revenue_from_sales is null                               -- in GL but not in sales data
   or abs(p.revenue_from_gl - s.revenue_from_sales) > 0.01       -- amounts differ by more than 1 cent