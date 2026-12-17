{{ config(materialized='table') }}

SELECT
    customer_unique_id,
    total_orders,
    total_items,
    total_product_value,
    total_freight,
    total_spending,
    first_order_date,
    last_order_date,
    CASE
        WHEN total_spending >= 1000 THEN 'High Value'
        WHEN total_spending >= 500 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM {{ ref('int_customer_orders') }}
