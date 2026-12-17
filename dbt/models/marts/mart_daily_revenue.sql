{{ config(materialized='table') }}

SELECT
    CAST(order_purchase_timestamp AS DATE) AS order_date,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(*) AS total_items,
    SUM(price) AS total_revenue,
    SUM(freight_value) AS total_freight
FROM {{ ref('int_order_details') }}
WHERE order_status = 'delivered'
GROUP BY CAST(order_purchase_timestamp AS DATE)
