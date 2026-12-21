{{
    config(
        materialized = 'table',
        tags         = ['silver', 'daily'],
        description  = 'dbt_utils pivot test — order counts by status'
    )
}}

WITH source AS (

    SELECT *
    FROM {{ ref('bronze_orders') }}

),

{% set statuses = dbt_utils.get_column_values(
    table  = ref('bronze_orders'),
    column = 'status'
) %}

final AS (

    SELECT
        {% for status in statuses %}
        SUM(CASE WHEN status = '{{ status }}' THEN 1 ELSE 0 END) AS {{ status }}_count
        {{ "," if not loop.last }}
        {% endfor %}
    FROM source

)

SELECT * FROM final
