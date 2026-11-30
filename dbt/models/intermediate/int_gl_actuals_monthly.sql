with gl_actuals as (
    
    select * from {{ ref('stg_gl_actuals') }} 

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