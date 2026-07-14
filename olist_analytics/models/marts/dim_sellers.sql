with sellers as (
    select * from {{ ref('stg_sellers') }}
)

select
    seller_id,
    zip_code,
    seller_city,
    seller_state
from sellers