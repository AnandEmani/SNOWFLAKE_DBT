with cte1 as (
    select t.*, w.*
     from {{ ref('trip_fct') }} as t 
     left join {{ ref('daily_weather') }} as w
    on t.TRIP_DATE=date(w.DT)
)
select * from cte1