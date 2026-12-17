{{
    config(
        materialized = 'table',
        tags         = ['silver', 'daily'],
        description  = 'macro test'
    
    )
}}


WITH source AS (
    SELECT * FROM {{ ref('bronze_order_items') }}
)

SELECT 
     order_id,
     {{ cents_to_dollars('sale_price', 4) }} AS total_amount_dollars
FROM source 