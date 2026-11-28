
WITH returns AS (
        SELECT 
            sales_id,
            date_sk,
            store_sk,
            product_sk,
            returned_qty,
            return_reason,
            refund_amount
            
        FROM {{ref('bronze_fact_returns')}}
),

dim_date As (
    SELECT 
        date_sk,
        date,
        day,
        month,
        month_name,
        quarter,
        year,
        day_of_week,
        is_weekend
    FROM {{ref('bronze_dim_date')}}
),
dim_store As (
    SELECT
        store_sk,
        store_code,
        store_name,
        city,
        state_province,
        region,
        country
    FROM {{ref('bronze_dim_store')}}
),

dim_product As (
    SELECT 
        product_sk,
        product_code,
        product_name,
        department,
        category,
        list_price
    FROM {{ref('bronze_dim_product')}}
)

SELECT 
        s.return_reason,
        d.date,
        d.day,
        d.month,
        d.month_name,
        d.quarter,
        d.year,
        d.day_of_week,
        d.is_weekend,
        ds.store_name,
        ds.city,
        ds.state_province,
        ds.region,
        ds.country,
        dp.product_name,
        dp.department,
        dp.category,
        SUM(dp.list_price) as total_list_price,
        COUNT(distinct sales_id) as total_orders,
        SUM(s.returned_qty) as total_returned_qty,
        SUM(s.refund_amount) as total_refund_amount
FROM returns s
LEFT JOIN dim_date d
    ON d.date_sk = s.date_sk
LEFT JOIN dim_store ds 
    ON ds.store_sk = s.store_sk
LEFT JOIN dim_product dp
    ON dp.product_sk = s.product_sk
GROUP BY  s.return_reason,
        d.date,
        d.day,
        d.month,
        d.month_name,
        d.quarter,
        d.year,
        d.day_of_week,
        d.is_weekend,
        ds.store_name,
        ds.city,
        ds.state_province,
        ds.region,
        ds.country,
        dp.product_name,
        dp.department,
        dp.category
