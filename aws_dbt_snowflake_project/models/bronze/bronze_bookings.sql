
/*
--select * from {{source('staging','bookings')}} 


{# {% set incremental_flag = 1 %}
{% set incremental_col = 'CREATED_AT'%}

SELECT * FROM {{ source('staging','hosts') }}
{% if incremental_flag == 1 %}
    where {{incremental_col}} > (select coalesce(max({{incremental_col}}), '1900-01-01')
     from {{this}} )
{% endif %}   
This technique was shown in tutorial
   #}
*/



{{ config(materialized='incremental') }}   

SELECT * FROM {{source('staging','bookings') }}

{% if is_incremental() %}
  WHERE CREATED_AT > coalesce((select max(CREATED_AT) from {{ this }}), '1900-01-01')
{% endif %} 
