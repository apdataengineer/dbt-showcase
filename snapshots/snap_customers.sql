-- snap_customers.sql
-- Snapshot  : SCD Type 2 tracking of customer profile changes
-- Strategy  : timestamp — watches updated_at column
-- Source    : bronze_customers (cleaned customer data)
-- Use case  : Track when customers change country, age_group, or other attributes

{% snapshot snap_customers %}

    {{
        config(
            target_schema = 'snapshots',
            unique_key    = 'customer_id',
            strategy      = 'timestamp',
            updated_at    = 'signup_date',
            invalidate_hard_deletes = True
        )
    }}

    SELECT
        customer_id,
        first_name,
        last_name,
        email,
        country,
        city,
        age,
        TIMESTAMP(signup_date) AS signup_date     -- cast DATE → TIMESTAMP for snapshot strategy
    FROM {{ ref('bronze_customers') }}

{% endsnapshot %}
