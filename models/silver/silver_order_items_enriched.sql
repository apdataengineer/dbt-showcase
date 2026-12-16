-- silver_order_items_enriched.sql
-- Layer    : Silver
-- Purpose  : Join order items + products, calculate revenue and margin metrics
-- Upstream : bronze_order_items, bronze_products

{{
    config(
        materialized = 'table',
        tags         = ['silver', 'daily'],
        description  = 'Order items enriched with product details and gross margin metrics.',
        partition_by = {
            "field"       : "created_date",
            "data_type"   : "date",
            "granularity" : "month"
        },
        cluster_by   = ["category", "department", "brand"]
    )
}}

SELECT
    oi.order_item_id,
    oi.order_id,
    oi.customer_id,
    oi.product_id,
    oi.status,
    oi.sale_price,
    oi.created_date,
    oi.returned_date,

    -- Product details
    p.product_name,
    p.category,
    p.department,
    p.brand,
    p.cost,
    p.retail_price,

    -- Derived revenue metrics
    ROUND(oi.sale_price - p.cost, 2)                AS gross_margin,
    ROUND(
        (oi.sale_price - p.cost) / NULLIF(oi.sale_price, 0) * 100,
    2)                                               AS margin_pct,
    CASE
        WHEN oi.status = 'returned' THEN oi.sale_price
        ELSE 0
    END                                              AS refund_amount

FROM {{ ref('bronze_order_items') }} oi
LEFT JOIN {{ ref('bronze_products') }} p
       ON oi.product_id = p.product_id
