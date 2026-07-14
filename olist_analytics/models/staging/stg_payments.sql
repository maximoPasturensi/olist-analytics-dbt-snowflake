with source as (
    select * from {{ source('olist_raw', 'raw_payments') }}
)

select
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value::number(10,2) as payment_value
from source