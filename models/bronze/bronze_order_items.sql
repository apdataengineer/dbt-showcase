-- bronze_order_items.sql
-- Layer    : Bronze
-- Purpose  : Light cleaning of raw order line items. No joins. No business logic.
-- Source   : bigquery-public-data.thelook_ecommerce.order_items

{{
    config(
        materialized = 'table',
        tags         = ['bronze', 'daily'],
        description  = 'Lightly cleaned order line items from raw source. 1:1 with source table.',
        partition_by = {
            "field"       : "created_date",
            "data_type"   : "date",
            "granularity" : "month"
        },
        cluster_by   = ["order_id", "product_id"]
    )
}}

SELECT
    id                              AS order_item_id,
    order_id,
    user_id                         AS customer_id,
    product_id,
    inventory_item_id,
    LOWER(status)                   AS status,
    ROUND(sale_price, 2)            AS sale_price,
    DATE(created_at)                AS created_date,
    DATE(shipped_at)                AS shipped_date,
    DATE(delivered_at)              AS delivered_date,
    DATE(returned_at)               AS returned_date
FROM {{ source('thelook_ecommerce', 'order_items') }}
WHERE id IS NOT NULL
