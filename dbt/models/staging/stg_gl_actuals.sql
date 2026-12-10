    with source as (

        select * from {{ source('bronze','fact_gl_actuals') }}
        {{ limit_data_in_dev('posting_date') }}

    ),

    renamed as (

    select 
        cast(journal_line_id as bigint) as journal_line_id,
        journal_id,
        cast(posting_date as date) as posting_date,
        cast(period as date) as period_month,
        entity_id,
        cast(account_id as int) as account_id,
        department_id,
        product_line_id,
        description as line_description,
        source_system,
        cast(amount_eur as decimal(18,2)) as amount_eur,
        _ingested_at

    from source

    )
    select * from renamed