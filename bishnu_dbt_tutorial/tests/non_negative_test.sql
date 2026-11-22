SELECT *
FROM {{ref('bronze_fact_sales')}}
Where 1=1
and gross_amount < 0
and net_amount < 0