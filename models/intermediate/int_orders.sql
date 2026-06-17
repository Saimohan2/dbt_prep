{{config(materialized = 'table')}}

select o.order_id,
        c.customer_name,
        o.product_id,
        o.quantity,
        o.amount,
        o.order_ts
from {{ref('orders_staging')}} o
join {{ref('customers_staging')}} c
on o.customer_id = c.customer_id