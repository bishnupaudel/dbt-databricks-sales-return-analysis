SELECT 
    sales_id,
    date_sk,
    store_sk,
    product_sk,
    returned_qty,
    return_reason,
    cast(refund_amount as decimal(10,2)) as refund_amount
FROM {{ref('bronze_fact_returns')}}