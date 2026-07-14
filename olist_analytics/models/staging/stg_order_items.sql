with source as (
    select * from {{ source('olist_raw', 'raw_order_items') }}
)

select
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date::timestamp as shipping_limit_at,
    price::number(10,2)            as price,
    freight_value::number(10,2)   as freight_value
from source