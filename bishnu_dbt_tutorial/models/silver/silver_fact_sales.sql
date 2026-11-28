SELECT sales_id,
        date_sk,
        store_sk,
        product_sk,
        customer_sk,
        promotion_sk,
        quantity,
        unit_price,
        cast(gross_amount as decimal(10,2)) as gross_amount,
        cast(discount_amount as decimal(10,2)) as discount_amount,
        cast(net_amount as decimal(10,2)) as net_amount,
        payment_method
FROM {{ref('bronze_fact_sales')}}