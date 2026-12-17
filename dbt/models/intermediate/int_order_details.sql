{{ config(materialized='view') }}

SELECT
    o.order_id,
    o.customer_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    o.order_status,
    o.order_purchase_timestamp,
    i.order_item_id,
    i.product_id,
    p.product_category_name,
    i.price,
    i.freight_value,
    i.price + i.freight_value AS total_amount
FROM {{ ref('stg_orders') }} o
JOIN {{ ref('stg_order_items') }} i
    ON o.order_id = i.order_id
LEFT JOIN {{ ref('stg_customers') }} c
    ON o.customer_id = c.customer_id
LEFT JOIN {{ ref('stg_products') }} p
    ON i.product_id = p.product_id
