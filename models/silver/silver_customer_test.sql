{{
    config(
        materialized = 'table',
        tags         = ['silver', 'daily'],
        description  = 'Variable test.'
    
    )
}}



WITH source AS (

    SELECT * 
    FROM {{ ref('bronze_customers') }}

)

SELECT * FROM source
WHERE source.signup_date >= '{{ var('start_date') }}'