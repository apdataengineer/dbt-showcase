-- gold_fact_orders.sql
-- Layer    : Gold
-- Purpose  : Final fact table — one row per order. BI-ready, partitioned and clustered.
-- Upstream : silver_orders_enriched

{{
    config(
        materialized = 'table',
        tags         = ['gold', 'daily'],
        description  = 'Final fact table of orders. One row per order. Partitioned monthly, clustered by country and status.',
        partition_by = {
            "field"       : "order_date",
            "data_type"   : "date",
            "granularity" : "month"
        },
        cluster_by   = ["country", "status"],
        post_hook    = "{{ log_model_refresh(layer='gold') }}"
    )
}}

SELECT
    order_id,
    order_date,
    status,
    item_count,
    is_returned,
    days_to_deliver,
    shipped_date,
    delivered_date,
    returned_date,
    customer_id,
    first_name,
    last_name,
    country,
    city,
    age_group
FROM {{ ref('silver_orders_enriched') }}
