{{ config(materialized='view') }}

SELECT
    product_id,
    COALESCE(NULLIF(TRIM(product_category_name), ''), 'unknown')
        AS product_category_name,
    CAST(NULLIF(product_weight_g, '') AS DOUBLE) AS product_weight_g,
    CAST(NULLIF(product_length_cm, '') AS DOUBLE) AS product_length_cm,
    CAST(NULLIF(product_height_cm, '') AS DOUBLE) AS product_height_cm,
    CAST(NULLIF(product_width_cm, '') AS DOUBLE) AS product_width_cm
FROM {{ source('olist_raw', 'products') }}
