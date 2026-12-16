-- gold_dim_customers.sql
-- Layer    : Gold
-- Purpose  : Customer dimension table with lifetime value metrics.
-- Upstream : bronze_customers, silver_orders_enriched, silver_order_items_enriched

{{
    config(
        materialized = 'table',
        tags         = ['gold', 'daily'],
        description  = 'Customer dimension with aggregated lifetime value, order counts and recency.',
        cluster_by   = ["country", "age_group"]
    )
}}

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.country,
    c.city,
    c.age,
    o.age_group,
    c.signup_date,
    COUNT(DISTINCT o.order_id)              AS total_orders,
    ROUND(SUM(oi.sale_price), 2)            AS lifetime_value,
    MAX(o.order_date)                       AS last_order_date
FROM {{ ref('bronze_customers') }} c
LEFT JOIN {{ ref('silver_orders_enriched') }} o   USING (customer_id)
LEFT JOIN {{ ref('silver_order_items_enriched') }} oi USING (customer_id)
GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9
