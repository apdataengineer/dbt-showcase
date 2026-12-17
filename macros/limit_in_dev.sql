-- limit_in_dev.sql
-- Macro   : limit_in_dev
-- Purpose : Add LIMIT clause in dev to prevent expensive full table scans
--           No LIMIT added in prod/staging environments
-- Args    : n  (row limit, default 10000)
-- Usage   : {{ limit_in_dev() }}  or  {{ limit_in_dev(5000) }}

{% macro limit_in_dev(n=10000) %}
    {% if target.name == 'dev' %}
        LIMIT {{ n }}
    {% endif %}
{% endmacro %}
