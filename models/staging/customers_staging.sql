select cast(cust_id as int) as customer_id,
    upper(cust_name) as customer_name
from {{source("raw", "raw_customers")}}