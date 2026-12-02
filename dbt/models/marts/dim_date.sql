with calendar_date as (
    
    select * from {{ ref('stg_date') }}

),

final as (
    select 
         date_key, 
         calendar_date,
         calendar_year,
         calendar_quarter,
         month_number,
         month_name,
         year_month,
         month_start,
         fiscal_year,
         is_closed_period
    from calendar_date
)

select * from final