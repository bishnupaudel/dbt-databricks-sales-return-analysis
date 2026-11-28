{%- set inc_flag =  1 -%}
{%- set last_load = 3 -%}

{%- set column_lst = ['sales_id', 'date_sk', 'gross_amount'] -%}

SELECT 
    {%- for col in column_lst %}
        {{ col }}
        {%- if not loop.last %}, {% endif %}
    {%- endfor %}

FROM {{ref('bronze_fact_sales')}}
{%- if inc_flag == 1 %}
    WHERE date_sk > {{last_load}}
{%- endif %}