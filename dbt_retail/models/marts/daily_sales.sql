{{ config(materialized='table') }}

select
    sales_date,
    country,
    count(distinct invoice) as invoice_count,

    sum(case
        when revenue > 0 then revenue
        else 0
    end) as positive_sales,

    sum(case
        when revenue < 0 then -revenue
        else 0
    end) as negative_adjustments,

    sum(revenue) as net_sales

from {{ ref('fact_sales') }}

group by
    sales_date,
    country