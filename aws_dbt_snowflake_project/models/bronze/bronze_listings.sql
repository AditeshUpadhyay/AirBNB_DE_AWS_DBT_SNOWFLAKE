/* select * from {{source('staging','listings')}} */ 

{{ config(materialized='incremental') }}   

SELECT * FROM {{source('staging','listings') }}

{% if is_incremental() %}
  WHERE CREATED_AT > coalesce((select max(CREATED_AT) from {{ this }}), '1900-01-01')
{% endif %} 


