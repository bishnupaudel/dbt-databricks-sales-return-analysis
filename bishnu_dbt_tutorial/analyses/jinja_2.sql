{%- set apples=["Gala", "Green", "Fuji", "Pink lady"] -%}

{%- for apple in apples %}

    {%- if apple =='Fuji' %}

        I like {{apple}}
    
    {%- else %}

        I hate {{apple}}
    
    {%- endif %}

{%- endfor %}