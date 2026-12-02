with fc_6_6 as (

    select 
        
        period_month,
        entity_id,
        account_id,
        department_id,
        product_line_id,
        amount_eur  as forecast_amount
    from {{ ref('fct_pnl_monthly') }}
    where scenario_id= 'FC_6_6' and period_month between '2026-01-01' and '2026-06-01'
    
    
), 
    act_h1 as (


       select 
        
        period_month,
        entity_id,
        account_id,
        department_id,
        product_line_id,
        amount_eur  as actual_amount
    from {{ ref('fct_pnl_monthly') }}
    where scenario_id= 'ACT' and period_month between '2026-01-01' and '2026-06-01'
   

    ),

    fc_9_3 as (

            select 
        
        period_month,
        entity_id,
        account_id,
        department_id,
        product_line_id,
        amount_eur  as forecast_amount
    from {{ ref('fct_pnl_monthly') }}
    where scenario_id= 'FC_9_3' and period_month between '2026-01-01' and '2026-09-01'

    ),
        
        act_9m as (

        select 
        
        period_month,
        entity_id,
        account_id,
        department_id,
        product_line_id,
        amount_eur  as actual_amount
    from {{ ref('fct_pnl_monthly') }}
    where scenario_id= 'ACT' and period_month between '2026-01-01' and '2026-09-01'
   

    ),



    mismatches_6_6 as (

    select  
    'FC_6_6' as scenario_id,
    coalesce(a.period_month, f6.period_month)         as period_month,
    coalesce(a.entity_id, f6.entity_id)               as entity_id,
    coalesce(a.product_line_id, f6.product_line_id)   as product_line_id,
    coalesce(a.account_id, f6.account_id)   as  account_id,
    coalesce(a.department_id, f6.department_id) as department_id,
    f6.forecast_amount,
    a.actual_amount
    from fc_6_6 f6
    full outer join act_h1 a
    on a.period_month=f6.period_month 
    and a.entity_id=f6.entity_id
    and  a.account_id = f6.account_id
    and a.department_id=f6.department_id
    and a.product_line_id <=> f6.product_line_id
    where a.actual_amount is null                                  
   or f6.forecast_amount is null                               
   or abs(a.actual_amount - f6.forecast_amount) > 0.01

    ), 
    
       mismatches_9_3 as (

        select  
        'FC_9_3' as scenario_id,
        coalesce(a.period_month, f9.period_month)         as period_month,
    coalesce(a.entity_id, f9.entity_id)               as entity_id,
    coalesce(a.product_line_id, f9.product_line_id)   as product_line_id,
    coalesce(a.account_id, f9.account_id)   as  account_id,
    coalesce(a.department_id, f9.department_id) as department_id,
     f9.forecast_amount,
    a.actual_amount
    from fc_9_3 f9
    full outer join act_9m a
    on a.period_month=f9.period_month 
    and a.entity_id=f9.entity_id
    and  a.account_id = f9.account_id
    and a.department_id=f9.department_id
    and a.product_line_id <=> f9.product_line_id
    where a.actual_amount is null                                  
   or f9.forecast_amount is null                               
   or abs(a.actual_amount - f9.forecast_amount) > 0.01

    )

    select * from mismatches_6_6
    union all
    select * from mismatches_9_3


    