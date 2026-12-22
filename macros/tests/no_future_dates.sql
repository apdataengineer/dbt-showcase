-- no_future_dates.sql
-- Generic Test : no_future_dates
-- Purpose     : Fails if any date value is in the future
-- Args        : column_name  (date column to test)
--               primary_key  (key column to include in failure output, default 'id')
-- Usage       :
--   tests:
--     - no_future_dates:
--         primary_key: order_id
--         config:
--           store_failures: true

{% test no_future_dates(model, column_name, primary_key='id') %}

    SELECT
        {{ primary_key }}           AS primary_key_value,
        '{{ primary_key }}'         AS primary_key_name,
        {{ column_name }}           AS failed_value,
        '{{ column_name }}'         AS failed_column,
        CURRENT_TIMESTAMP()         AS tested_at
    FROM {{ model }}
    WHERE {{ column_name }} > CURRENT_DATE()

{% endtest %}
