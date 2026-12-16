-- gold_fact_order_items.sql
-- Layer    : Gold
-- Purpose  : Final fact table — one row per order line item. BI-ready, partitioned and clustered.
-- Upstream : silver_order_items_enriched

{{
    config(
        materialized = 'table',
        tags         = ['gold', 'daily'],
        description  = 'Final fact table of order line items. One row per item. Partitioned monthly, clustered by category and department.',
        partition_by = {
            "field"       : "created_date",
            "data_type"   : "date",
            "granularity" : "month"
        },
        cluster_by   = ["category", "department"]
    )
}}

SELECT
    order_item_id,
    order_id,
    customer_id,
    product_id,
    product_name,
    category,
    department,
    brand,
    status,
    sale_price,
    cost,
    gross_margin,
    margin_pct,
    refund_amount,
    created_date
FROM {{ ref('silver_order_items_enriched') }}
