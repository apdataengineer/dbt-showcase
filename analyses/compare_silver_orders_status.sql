-- analyses/compare_silver_orders_status.sql
-- Purpose  : Compare silver_orders_status vs silver_orders_status_1
-- How to use:
--   1. dbt compile --select compare_silver_orders_status
--   2. Copy SQL from target/compiled/
--   3. Run in BigQuery console to see differences

{{ audit_helper.compare_relations(
    a_relation = ref('silver_orders_status'),
    b_relation = ref('silver_orders_status_1'),
    summarize  = true
) }}
