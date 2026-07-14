with orders as (
    select * from {{ ref('stg_orders') }}
),

order_items as (
    select
        order_id,
        count(*) as total_items,
        sum(price) as items_total,
        sum(freight_value) as freight_total
    from {{ ref('stg_order_items') }}
    group by order_id
),

payments as (
    select
        order_id,
        sum(payment_value) as payment_total,
        count(distinct payment_type) as payment_methods_used
    from {{ ref('stg_payments') }}
    group by order_id
),

final as (
    select
        o.order_id,
        o.customer_id,
        o.order_status,
        o.order_purchase_at,
        o.order_approved_at,
        o.delivered_customer_at,
        o.estimated_delivery_at,
        datediff('day', o.order_purchase_at, o.delivered_customer_at) as delivery_days,
        datediff('day', o.delivered_customer_at, o.estimated_delivery_at) as days_vs_estimate,
        oi.total_items,
        oi.items_total,
        oi.freight_total,
        p.payment_total,
        p.payment_methods_used
    from orders o
    left join order_items oi on o.order_id = oi.order_id
    left join payments p on o.order_id = p.order_id
)

select * from final