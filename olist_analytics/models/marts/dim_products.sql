with products as (
    select * from {{ ref('stg_products') }}
),

category_translation as (
    select * from {{ ref('stg_category_translation') }}
),

final as (
    select
        p.product_id,
        p.product_category_name,
        coalesce(ct.category_name_en, 'unknown') as category_name_en,
        p.weight_g,
        p.length_cm,
        p.height_cm,
        p.width_cm
    from products p
    left join category_translation ct
        on p.product_category_name = ct.product_category_name
)

select * from final