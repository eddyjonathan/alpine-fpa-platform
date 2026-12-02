with account as (

    select * from {{ ref('stg_account') }}

),

final as (

    select 
        account_id,
        account_name,
        account_type,
        pl_line,
        pl_line_order,
        pl_sign,
        is_contra_account
    from account
)
select * from final