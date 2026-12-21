{{ audit_helper.compare_relations(
    a_relation = ref('silver_orders_status'),
    b_relation = ref('silver_orders_status_1'),
    summarize  = true
) }}