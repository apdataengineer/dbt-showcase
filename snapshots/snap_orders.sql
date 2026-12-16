-- snap_orders.sql
-- Snapshot  : SCD Type 2 tracking of order status changes
-- Strategy  : check — watches status column (no updated_at on orders)
-- Source    : bronze_orders
-- Use case  : Track order status transitions (placed → shipped → delivered → returned)

{% snapshot snap_orders %}

    {{
        config(
            target_schema = 'snapshots',
            unique_key    = 'order_id',
            strategy      = 'check',
            check_cols    = ['status'],
            invalidate_hard_deletes = True
        )
    }}

    SELECT
        order_id,
        customer_id,
        status,
        order_date,
        shipped_date,
        delivered_date,
        returned_date,
        item_count
    FROM {{ ref('bronze_orders') }}

{% endsnapshot %}
