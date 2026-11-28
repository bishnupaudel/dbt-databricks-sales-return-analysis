SELECT store_sk,
        store_code,
        lower(trim(store_name)) as store_name,
        lower(trim(city)) as city,
        lower(trim(state_province)) as state_province,
        lower(trim(region)) as region,
        lower(trim(country)) as country
FROM {{ref('bronze_dim_store')}}