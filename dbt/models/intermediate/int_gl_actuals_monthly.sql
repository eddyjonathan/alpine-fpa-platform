with gl_actuals as (
    
    select * from {{ ref('int_gl_journal_lines') }}  -- canged the source from ref('stg_gl_actuals') to ref('int_gl_journal_lines')

),

final as (

    select
        'ACT' as scenario_id,
        period_month,
        entity_id,
        account_id,
        department_id,
        product_line_id,
        sum(amount_eur) as amount_eur
    from gl_actuals
    group by period_month,
            entity_id,
            account_id,
            department_id,
            product_line_id
    

)
select * from final