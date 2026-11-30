with source as (
    
    select * from {{ source('bronze','dim_date') }}

),

renamed as (
    select 
        cast(date_key as int) as date_key, 
        cast(`date` as date) as calendar_date,
        cast(year as int) as calendar_year,
        quarter as calendar_quarter,
        cast(month_number as int) as month_number,
        month_name,
        year_month,
        cast(month_start as date) as month_start,
        fiscal_year,
        is_closed_period,
        _ingested_at

    from source
)

select * from renamed