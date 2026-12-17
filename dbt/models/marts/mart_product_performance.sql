{{ config(materialized='table') }}

SELECT
    product_id,
    product_category_name,
    COUNT(*) AS total_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(price) AS total_revenue,
    AVG(price) AS average_price
FROM {{ ref('int_order_details') }}
WHERE order_status = 'delivered'
GROUP BY product_id, product_category_name
