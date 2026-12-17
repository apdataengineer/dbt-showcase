{{
    config(
        materialized = 'table',
        tags         = ['silver', 'daily'],
        description  = 'Variable test.'
    
    )
}}


WITH source AS (
    SELECT * FROM {{ ref('bronze_orders') }}
)

SELECT 
     order_id,
     total_amount,
     {{ cents_to_dollars('total_amount', 4) }} AS total_amount_dollars
FROM source 