-- bronze_orders.sql
-- Layer    : Bronze
-- Purpose  : Light cleaning of raw orders. No joins. No business logic.
-- Source   : bigquery-public-data.thelook_ecommerce.orders

{{
    config(
        materialized = 'table',
        tags         = ['bronze', 'daily'],
        description  = 'Lightly cleaned orders from raw source. 1:1 with source table.'
    )
}}

SELECT
    order_id,
    user_id                         AS customer_id,
    LOWER(TRIM(status))             AS status,
    DATE(created_at)                AS order_date,
    DATE(returned_at)               AS returned_date,
    DATE(shipped_at)                AS shipped_date,
    DATE(delivered_at)              AS delivered_date,
    num_of_item                     AS item_count,
    gender
FROM {{ source('thelook_ecommerce', 'orders') }}
WHERE order_id IS NOT NULL
