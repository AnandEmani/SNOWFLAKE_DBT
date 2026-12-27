with cte as(

    select 
    date(to_timestamp(started_at)) as started_at,
    year(date(to_timestamp(started_at))) as year_started_at,
    month(date(to_timestamp(started_at))) as month_started_at,
    day(date(to_timestamp(started_at))) as day_started_at,
    dayname(date(to_timestamp(started_at))) as dayname_started_at,
    case 
        when dayname(to_timestamp(started_at)) in ('Sat', 'Sun') 
            then 'WeekEnd'
        else 'BusinessDay'
    end as day_type,

    case 
        when month(date(to_timestamp(started_at))) in (12,1,2) then 'Winter'
        when month(date(to_timestamp(started_at))) in (3,4,5) then 'Spring'
        when month(date(to_timestamp(started_at))) in (6,7,8) then 'Summer'
        else 'Autum'
    end as station_of_year


    from {{ source('demosourcename', 'bike') }}
    where started_at != 'started_at'
)

select * from cte

