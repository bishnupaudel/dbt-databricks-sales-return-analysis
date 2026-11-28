SELECT 
    customer_sk,
    customer_code,
    first_name,
    last_name,
    concat(first_name, ' ', last_name) as full_name,
    gender,
    loyalty_tier,
    signup_date,
    lower(trim(email)) as email,
    trim(phone) as phone
FROM {{ref('bronze_dim_customer')}}