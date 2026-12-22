-- log_model_refresh.sql
-- Reusable post-hook macro to log model refresh into the audit table.
-- Usage in model config:
--   post-hook: "{{ log_model_refresh(layer='gold') }}"

{% macro log_model_refresh(layer='unknown') %}

    INSERT INTO `{{ target.project }}.dbt_apdataengineer_audit.table_refresh_log`
        (table_name, layer, refreshed_at, target_name)
    VALUES
        ('{{ this }}', '{{ layer }}', CURRENT_TIMESTAMP(), '{{ target.name }}')

{% endmacro %}
