-- grant_select.sql
-- Post-hook macro to grant SELECT on a model to a service account.
-- Only runs in production to avoid unnecessary grants in dev.
--
-- Usage in model config:
--   post_hook: "{{ grant_select(role='serviceAccount:bi-reader@project.iam.gserviceaccount.com') }}"

{% macro grant_select(role) %}

    {% if target.name == 'prod' %}
        GRANT SELECT ON TABLE {{ this }} TO '{{ role }}'
    {% else %}
        SELECT 1  -- no-op in dev/staging
    {% endif %}

{% endmacro %}
