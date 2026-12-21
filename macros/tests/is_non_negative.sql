-- is_non_negative.sql
-- Generic Test : is_non_negative
-- Purpose     : Fails if any value in the column is < 0
-- Usage       : tests: - is_non_negative
-- Applies to  : Numeric columns where 0 is valid (refund_amount, discount)

{% test is_non_negative(model, column_name) %}

    SELECT
        {{ column_name }}
    FROM {{ model }}
    WHERE {{ column_name }} < 0

{% endtest %}
