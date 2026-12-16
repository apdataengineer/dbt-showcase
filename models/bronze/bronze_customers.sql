-- bronze_customers.sql
-- Layer    : Bronze
-- Purpose  : Light cleaning of raw user/customer data. No joins. No business logic.
-- Source   : bigquery-public-data.thelook_ecommerce.users

{{
    config(
        materialized = 'table',
        tags         = ['bronze', 'daily'],
        description  = 'Lightly cleaned customer profiles from raw source. 1:1 with source table.'
    )
}}

SELECT
    id                              AS customer_id,
    INITCAP(first_name)             AS first_name,
    INITCAP(last_name)              AS last_name,
    LOWER(email)                    AS email,
    country,
    city,
    age,
    gender,
    DATE(created_at)                AS signup_date
FROM {{ source('thelook_ecommerce', 'users') }}
WHERE id IS NOT NULL
