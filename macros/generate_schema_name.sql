-- generate_schema_name.sql
-- Macro   : generate_schema_name  (overrides dbt built-in)
-- Purpose : Control final BigQuery dataset name per environment
--           dev  → {target.schema}_{custom_schema}  e.g. dbt_asmit_bronze
--           prod → {custom_schema} exact             e.g. bronze
-- This macro is automatically called by dbt when resolving +schema configs

{% macro generate_schema_name(custom_schema_name, node) -%}
    {%- set default_schema = target.schema -%}
    {%- if custom_schema_name is none -%}
        {{ default_schema }}
    {%- else -%}
        {%- if target.name == 'prod' -%}
            {{ custom_schema_name | trim }}
        {%- else -%}
            {{ default_schema }}_{{ custom_schema_name | trim }}
        {%- endif -%}
    {%- endif -%}
{%- endmacro %}
