{{ config(materialized='view') }}

SELECT
    order_id,
    customer_id,
    LOWER(TRIM(order_status)) AS order_status,
    CAST(NULLIF(order_purchase_timestamp, '') AS TIMESTAMP)
        AS order_purchase_timestamp,
    CAST(NULLIF(order_approved_at, '') AS TIMESTAMP)
        AS order_approved_at,
    CAST(NULLIF(order_delivered_customer_date, '') AS TIMESTAMP)
        AS order_delivered_customer_date,
    CAST(NULLIF(order_estimated_delivery_date, '') AS TIMESTAMP)
        AS order_estimated_delivery_date
FROM {{ source('olist_raw', 'orders') }}
