-- is_positive.sql
-- Generic Test : is_positive
-- Purpose     : Fails if any value in the column is <= 0
-- Usage       : tests: - is_positive
-- Applies to  : Numeric columns (sale_price, amount, quantity)

{% test is_positive(model, column_name) %}

    SELECT
        {{ column_name }}
    FROM {{ model }}
    WHERE {{ column_name }} <= 0

{% endtest %}
