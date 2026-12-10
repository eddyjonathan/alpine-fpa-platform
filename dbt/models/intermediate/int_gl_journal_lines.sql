{{
    config(
        materialized = 'incremental',      
        unique_key = 'journal_line_id',    
        incremental_strategy = 'merge'     
    )
}}

with gl as (

    select * from {{ ref('stg_gl_actuals') }}

    {% if is_incremental() %}
   
    where _ingested_at > (
        select max(_ingested_at) - interval 3 days
        from {{ this }}
    )
    {% endif %}

)

select * from gl