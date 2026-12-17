{{ config(materialized='view') }}

SELECT
    customer_unique_id,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(*) AS total_items,
    SUM(price) AS total_product_value,
    SUM(freight_value) AS total_freight,
    SUM(total_amount) AS total_spending,
    MIN(order_purchase_timestamp) AS first_order_date,
    MAX(order_purchase_timestamp) AS last_order_date
FROM {{ ref('int_order_details') }}
WHERE order_status = 'delivered'
  AND customer_unique_id IS NOT NULL
GROUP BY customer_unique_id
