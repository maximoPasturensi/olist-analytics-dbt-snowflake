with source as (
    select * from {{ source('olist_raw', 'raw_category_translation') }}
)

select
    product_category_name,
    product_category_name_english as category_name_en
from source