-- silver_orders_enriched.sql
-- Layer    : Silver
-- Purpose  : Join orders + customers, apply business logic and derived fields
-- Upstream : bronze_orders, bronze_customers

{{
    config(
        materialized = 'table',
        tags         = ['silver', 'daily'],
        description  = 'Orders enriched with customer details and derived business fields.',
        partition_by = {
            "field"       : "order_date",
            "data_type"   : "date",
            "granularity" : "month"
        },
        cluster_by   = ["status", "country"]
    )
}}

WITH

orders AS (

    SELECT *
    FROM {{ ref('bronze_orders') }}

),

customers AS (

    SELECT *
    FROM {{ ref('bronze_customers') }}

),

joined AS (

    SELECT
        -- Order fields
        o.order_id,
        o.order_date,
        o.status,
        o.item_count,
        o.returned_date,
        o.shipped_date,
        o.delivered_date,

        -- Customer fields
        c.customer_id,
        c.first_name,
        c.last_name,
        c.email,
        c.country,
        c.city,
        c.age

    FROM orders o
    LEFT JOIN customers c
           ON o.customer_id = c.customer_id

),

with_business_logic AS (

    SELECT
        -- All joined fields
        order_id,
        order_date,
        status,
        item_count,
        returned_date,
        shipped_date,
        delivered_date,
        customer_id,
        first_name,
        last_name,
        email,
        country,
        city,
        age,

        -- Derived fields
        DATE_DIFF(delivered_date, order_date, DAY)  AS days_to_deliver,

        CASE
            WHEN status = 'returned' THEN TRUE
            ELSE FALSE
        END                                          AS is_returned,

        CASE
            WHEN age < 25 THEN 'Gen Z'
            WHEN age < 40 THEN 'Millennial'
            WHEN age < 55 THEN 'Gen X'
            ELSE 'Boomer+'
        END                                          AS age_group

    FROM joined

),

final AS (

    SELECT *
    FROM with_business_logic

)

SELECT * FROM final
