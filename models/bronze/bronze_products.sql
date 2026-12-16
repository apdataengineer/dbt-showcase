-- bronze_products.sql
-- Layer    : Bronze
-- Purpose  : Light cleaning of raw product catalog. No joins. No business logic.
-- Source   : bigquery-public-data.thelook_ecommerce.products

{{
    config(
        materialized = 'table',
        tags         = ['bronze', 'daily'],
        description  = 'Lightly cleaned product catalog from raw source. 1:1 with source table.'
    )
}}

SELECT
    id                              AS product_id,
    INITCAP(name)                   AS product_name,
    LOWER(category)                 AS category,
    LOWER(department)               AS department,
    brand,
    ROUND(cost, 2)                  AS cost,
    ROUND(retail_price, 2)          AS retail_price
FROM {{ source('thelook_ecommerce', 'products') }}
WHERE id IS NOT NULL
