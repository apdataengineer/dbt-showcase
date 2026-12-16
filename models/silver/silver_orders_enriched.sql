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

SELECT
    o.order_id,
    o.order_date,
    o.status,
    o.item_count,
    o.returned_date,
    o.shipped_date,
    o.delivered_date,

    -- Customer details
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.country,
    c.city,
    c.age,

    -- Derived business fields
    DATE_DIFF(o.delivered_date, o.order_date, DAY)  AS days_to_deliver,
    CASE
        WHEN o.status = 'returned' THEN TRUE
        ELSE FALSE
    END                                              AS is_returned,
    CASE
        WHEN c.age < 25  THEN 'Gen Z'
        WHEN c.age < 40  THEN 'Millennial'
        WHEN c.age < 55  THEN 'Gen X'
        ELSE 'Boomer+'
    END                                              AS age_group

FROM {{ ref('bronze_orders') }} o
LEFT JOIN {{ ref('bronze_customers') }} c
       ON o.customer_id = c.customer_id
