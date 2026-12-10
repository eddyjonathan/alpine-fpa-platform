-- Revenue drivers: units and price, per month x entity x product line x scenario
with source as (
    select * from {{ source('bronze', 'fact_sales_volume') }}
    {{ limit_data_in_dev('period') }}
),
renamed as (
    select
        scenario_id,
        cast(period as date)                            as period_month,
        entity_id,
        product_line_id,
        cast(units as int)                              as units_sold,
        cast(avg_selling_price_eur as decimal(18,2))    as avg_selling_price_eur,
        cast(gross_revenue_eur as decimal(18,2))        as gross_revenue_eur,  -- = units x price
        _ingested_at
    from source
)
select * from renamed