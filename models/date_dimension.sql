with cte as(

    select 
    date(to_timestamp(started_at)) as started_at,
    year(date(to_timestamp(started_at))) as year_started_at,
    month(date(to_timestamp(started_at))) as month_started_at,
    day(date(to_timestamp(started_at))) as day_started_at,
    dayname(date(to_timestamp(started_at))) as dayname_started_at,
    {{weekday_function('started_at')}} as day_type,
    {{season_function('started_at')}} as station_of_year
    from {{ source('demosourcename', 'bike') }}
    where started_at != 'started_at'
)

select * from cte