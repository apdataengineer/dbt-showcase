-- get_age_group.sql
-- Macro   : get_age_group
-- Purpose : Reusable age group classification CASE WHEN
-- Args    : age_column  (column reference containing age value)
-- Usage   : {{ get_age_group('c.age') }} AS age_group

{% macro get_age_group(age_column) %}
    CASE
        WHEN {{ age_column }} < 25 THEN 'Gen Z'
        WHEN {{ age_column }} < 40 THEN 'Millennial'
        WHEN {{ age_column }} < 55 THEN 'Gen X'
        ELSE 'Boomer+'
    END
{% endmacro %}
