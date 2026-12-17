-- safe_divide.sql
-- Macro   : safe_divide
-- Purpose : Safe division — prevents divide-by-zero errors
-- Args    : numerator   (column or expression)
--           denominator (column or expression)
--           precision   (decimal places, default 2)
-- Usage   : {{ safe_divide('gross_margin', 'sale_price') }}

{% macro safe_divide(numerator, denominator, precision=2) %}
    ROUND(
        {{ numerator }} / NULLIF({{ denominator }}, 0),
    {{ precision }})
{% endmacro %}
