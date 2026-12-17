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

WITH

order_items AS (

    SELECT *
    FROM {{ ref('bronze_order_items') }}

),

products AS (

    SELECT *
    FROM {{ ref('bronze_products') }}

),

joined AS (

    SELECT
        -- Order item fields
        oi.order_item_id,
        oi.order_id,
        oi.customer_id,
        oi.product_id,
        oi.status,
        oi.sale_price,
        oi.created_date,
        oi.returned_date,

        -- Product fields
        p.product_name,
        p.category,
        p.department,
        p.brand,
        p.cost,
        p.retail_price

    FROM order_items oi
    LEFT JOIN products p
           ON oi.product_id = p.product_id

),

with_revenue_metrics AS (

    SELECT
        -- All joined fields
        order_item_id,
        order_id,
        customer_id,
        product_id,
        status,
        sale_price,
        created_date,
        returned_date,
        product_name,
        category,
        department,
        brand,
        cost,
        retail_price,

        -- Derived revenue metrics
        ROUND(sale_price - cost, 2)                             AS gross_margin,

        ROUND(
            (sale_price - cost) / NULLIF(sale_price, 0) * 100,
        2)                                                       AS margin_pct,

        CASE
            WHEN status = 'returned' THEN sale_price
            ELSE 0
        END                                                      AS refund_amount

    FROM joined

),

final AS (

    SELECT *
    FROM with_revenue_metrics

)

SELECT * FROM final
