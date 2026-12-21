-- row_count_within_range.sql
-- Generic Test : row_count_within_range
-- Purpose     : Fails if table row count is outside expected min/max bounds
-- Usage       :
--   tests:
--     - row_count_within_range:
--         column_name: order_id
--         min_rows: 10000
--         max_rows: 50000000
-- Applies to  : Model-level test on any table

{% test row_count_within_range(model, column_name, min_rows, max_rows) %}

    WITH row_count AS (

        SELECT COUNT(*) AS total_rows
        FROM {{ model }}

    )

    SELECT total_rows
    FROM row_count
    WHERE total_rows < {{ min_rows }}
       OR total_rows > {{ max_rows }}

{% endtest %}
