{{ config(materialized='view') }}

SELECT
    order_id,
    CAST(order_item_id AS INTEGER) AS order_item_id,
    product_id,
    seller_id,
    CAST(price AS DECIMAL(18,2)) AS price,
    CAST(freight_value AS DECIMAL(18,2)) AS freight_value
FROM {{ source('olist_raw', 'order_items') }}
