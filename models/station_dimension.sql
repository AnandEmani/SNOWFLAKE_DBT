with cte1 as(
    select START_STATION_ID as STATION_ID,
    START_STATION_NAME as STATION_NAME,
    START_LAT as STATION_LAT,
    START_LNG as STATION_LNG
     from {{ source('demosourcename', 'bike') }}
     where STARTED_AT != 'started_at'
)
select * from cte1