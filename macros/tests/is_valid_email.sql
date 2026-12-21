-- is_valid_email.sql
-- Generic Test : is_valid_email
-- Purpose     : Fails if any value does not match standard email format
-- Usage       : tests: - is_valid_email
-- Applies to  : Email columns (email, customer_email, contact_email)
-- Note        : Skips NULL values — combine with not_null test separately

{% test is_valid_email(model, column_name) %}

    SELECT
        {{ column_name }}
    FROM {{ model }}
    WHERE {{ column_name }} IS NOT NULL
      AND NOT REGEXP_CONTAINS(
            {{ column_name }},
            r'^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$'
          )

{% endtest %}
