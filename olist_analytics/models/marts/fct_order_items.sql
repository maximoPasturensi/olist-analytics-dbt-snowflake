with order_items as (
    select * from {{ ref('stg_order_items') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
),

final as (
    select
        oi.order_id,
        oi.order_item_id,
        oi.product_id,
        oi.seller_id,
        o.customer_id,
        o.order_purchase_at,
        o.order_status,
        oi.price,
        oi.freight_value,
        oi.price + oi.freight_value as total_item_value
    from order_items oi
    left join orders o
        on oi.order_id = o.order_id
)

select * from final