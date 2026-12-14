{{ config(materialized='table') }}

with ranked as (

    select
        stock_code,
        description,
        row_number() over (
            partition by stock_code
            order by invoice_date desc,
                     description desc
        ) as rn
    from {{ source('silver', 'sales_clean') }}
    where description is not null

)

select
    stock_code,
    description
from ranked
where rn = 1