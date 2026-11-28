
WITH sales AS (
        SELECT 
            sales_id,
            customer_sk,
            date_sk,
            store_sk,
            product_sk,
            quantity,
            unit_price,
            gross_amount,
            discount_amount,
            net_amount,
            payment_method
        FROM {{ref('silver_fact_sales')}}
),
customer AS (
    SELECT 
        customer_code,
        gender, 
        customer_sk,
        loyalty_tier,
        signup_date
    FROM {{ref('silver_dim_customer')}}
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
    FROM {{ref('silver_dim_date')}}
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
    FROM {{ref('silver_dim_store')}}
),

dim_product As (
    SELECT 
        product_sk,
        product_code,
        product_name,
        department,
        category,
        list_price
    FROM {{ref('silver_dim_product')}}
)

SELECT 
        s.payment_method ,
        c.gender, 
        c.loyalty_tier,
        c.signup_date,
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
        SUM(dp.list_price) as total_sales_list_price,
        COUNT(DISTINCT s.sales_id) as total_sales_order,
        SUM(s.quantity) as total_sales_quantity,
        SUM(s.unit_price) as total_sales_unit_price,
        SUM(s.gross_amount) as total_sales_gross_amount,
        SUM(s.discount_amount) as total_sales_discount_amout,
        SUM(s.net_amount) as total_sales_net_amount,
        SUM(s.discount_amount)*100/  SUM(s.gross_amount) as sales_discount_pct
FROM sales s
LEFT JOIN customer c 
    ON s.customer_sk = c.customer_sk
LEFT JOIN dim_date d
    ON d.date_sk = s.date_sk
LEFT JOIN dim_store ds 
    ON ds.store_sk = s.store_sk
LEFT JOIN dim_product dp
    ON dp.product_sk = s.product_sk
GROUP BY  s.payment_method ,
        c.gender, 
        c.loyalty_tier,
        c.signup_date,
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