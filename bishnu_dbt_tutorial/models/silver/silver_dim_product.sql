SELECT 
    product_sk,
    product_code,
    lower(trim(product_name)) as product_name,
    lower(trim(department)) as department,
    lower(trim(category)) as category,
    supplier_sk,
    cast(list_price as decimal(10,2)) as list_price
FROM {{ref('bronze_dim_product')}}