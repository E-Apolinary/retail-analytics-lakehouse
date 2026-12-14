{{ config(materialized='table') }}

select
    invoice,
    stock_code,
    customer_id,
    invoice_date,
    sales_date,
    country,
    quantity,
    price,
    revenue
from {{ source('silver', 'sales_clean') }}