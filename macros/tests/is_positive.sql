-- is_positive.sql
-- Generic Test : is_positive
-- Purpose     : Fails if any value in the column is <= 0
-- Args        : column_name  (column to test)
--               primary_key  (key column to include in failure output, default 'id')
-- Usage       :
--   tests:
--     - is_positive:
--         primary_key: order_item_id
--         config:
--           store_failures: true

{% test is_positive(model, column_name, primary_key='id') %}

    SELECT
        {{ primary_key }}           AS primary_key_value,
        '{{ primary_key }}'         AS primary_key_name,
        {{ column_name }}           AS failed_value,
        '{{ column_name }}'         AS failed_column,
        CURRENT_TIMESTAMP()         AS tested_at
    FROM {{ model }}
    WHERE {{ column_name }} <= 0

{% endtest %}
