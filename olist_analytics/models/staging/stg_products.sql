with source as (
    select * from {{ source('olist_raw', 'raw_products') }}
)

select
    product_id,
    product_category_name,
    product_weight_g::number as weight_g,
    product_length_cm::number as length_cm,
    product_height_cm::number as height_cm,
    product_width_cm::number as width_cm
from source