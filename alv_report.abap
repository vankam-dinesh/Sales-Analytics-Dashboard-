REPORT zsales_dashboard.

SELECT region, SUM(amount) AS total_sales
FROM zsales
GROUP BY region
INTO TABLE @DATA(result).

cl_salv_table=>factory( IMPORTING r_salv_table = DATA(alv)
                        CHANGING t_table = result ).
alv->display( ).