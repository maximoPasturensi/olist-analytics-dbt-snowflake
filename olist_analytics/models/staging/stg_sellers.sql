with source as (
    select * from {{ source('olist_raw', 'raw_sellers') }}
)

select
    seller_id,
    seller_zip_code_prefix as zip_code,
    seller_city,
    seller_state
from source