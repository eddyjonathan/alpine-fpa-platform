with pnl_layout as (

    select 
        layout_order,
        layout_line,
        line_type,
        pl_line_order
    from {{ ref('pnl_layout') }}
)
select * from pnl_layout