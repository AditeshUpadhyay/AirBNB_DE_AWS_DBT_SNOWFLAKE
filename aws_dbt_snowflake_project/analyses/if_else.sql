/*
the files inside analysis folder are not uploaded on git/production!
They are mere here for analysis and test
*/ 
-- WE CAN PARAMETER SOMETHING AND USE
{% set flag = 2%}

SELECT * FROM {{ref('bronze_bookings')}}
{% if flag == 1 %}
    where nights_booked>1
{%else%}
    WHERE NIGHTS_BOOKED=1    
{% endif %}