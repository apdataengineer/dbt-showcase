-- no_future_dates.sql
-- Generic Test : no_future_dates
-- Purpose     : Fails if any date value is in the future
-- Usage       : tests: - no_future_dates
-- Applies to  : Date columns (order_date, signup_date, shipped_date)

{% test no_future_dates(model, column_name) %}

    SELECT
        {{ column_name }}
    FROM {{ model }}
    WHERE {{ column_name }} > CURRENT_DATE()

{% endtest %}
