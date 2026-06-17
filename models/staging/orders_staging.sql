select
    cast(order_id as int) as order_id,
    cast(cust_id as int) as customer_id,
    cast(product_id as int) as product_id,
    cast(quantity as int) as quantity,
    cast(amount as int) as amount,
    try_to_timestamp(order_ts, 'DD-MM-YYYY HH24:MI') as order_ts
from {{ source("raw", "raw_orders") }}
where
    order_id is not null
    and cust_id is not null
    and product_id is not null
    and order_ts is not null
