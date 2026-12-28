with cte1 as(
    select  date(time) as dt, CLOUDS, HUMIDITY,  PRESSURE, TEMPERATURE , WEATHER 
    from {{ source('demosourcename', 'weather') }}
),
cte2 as(
select dt,  WEATHER,
round(avg(CLOUDS),2) as AVG_CLOUDS, 
round(avg(HUMIDITY),2) as AVG_HUMIDITY,  
round(avg(PRESSURE),2) as AVG_PRESSURE, 
round(avg(TEMPERATURE),2) as AVG_TEMPERATURE
from cte1
group by dt, WEATHER
qualify row_number() over (partition by dt order by count(weather) desc) = 1
order by dt asc)
select * from cte2