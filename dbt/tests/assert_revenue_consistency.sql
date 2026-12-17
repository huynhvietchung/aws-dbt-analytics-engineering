WITH source_revenue AS (
    SELECT SUM(i.price) AS revenue
    FROM {{ ref('stg_order_items') }} i
    JOIN {{ ref('stg_orders') }} o
        ON i.order_id = o.order_id
    WHERE o.order_status = 'delivered'
),
mart_revenue AS (
    SELECT SUM(total_revenue) AS revenue
    FROM {{ ref('mart_daily_revenue') }}
)
SELECT
    s.revenue AS source_revenue,
    m.revenue AS mart_revenue
FROM source_revenue s
CROSS JOIN mart_revenue m
WHERE s.revenue IS NULL
   OR m.revenue IS NULL
   OR s.revenue <> m.revenue
