SELECT
    customer_id,
    order_id,
    order_date
FROM {{source('northwind', 'orders')}}
