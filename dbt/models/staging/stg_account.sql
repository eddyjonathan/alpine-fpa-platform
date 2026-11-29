with source as (

    select * from {{ source('bronze','dim_account') }}

),

renamed as (

    select
        cast(account_id as int) as account_id,
        account_name,
        account_type,
        pl_line,
        cast(pl_line_order as int) as pl_line_order,
        cast(pl_sign as int) as pl_sign,
        is_contra_account,
        _ingested_at
    from source

)

select * from renamed