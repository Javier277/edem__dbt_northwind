WITH amounts AS (
    SELECT
        order_id,
        product_id,
        unit_price,
        quantity,
        discount_rate,
        (unit_price * quantity) AS gross_amount
    FROM
        {{ref('stg_orders_details')}}
)
SELECT
    order_id,
    product_id,
    unit_price,
    quantity,
    discount_rate,
    gross_amount,
    gross_amount * discount_rate AS discount_amount,
    gross_amount * (1 - discount_rate) AS net_amount
FROM amounts
