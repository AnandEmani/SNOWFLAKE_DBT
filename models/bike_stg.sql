with cte1 as(
    select 
    RIDE_ID,
    replace(STARTED_AT,'"','') as STARTED_AT,
    replace(ENDED_AT,'"','') as ENDED_AT,
    START_STATION_NAME,
    START_STATION_ID,
    END_STATION_NAME,
    END_STATION_ID,
    START_LAT,
    START_LNG,
    END_LAT,
    END_LNG,
    MEMBER_CASUAL
     from {{ source('demosourcename', 'bike') }}
     where RIDE_ID != 'bikeid' and STARTED_AT not in ('""starttime""', '"starttime"', 'starttime')
)
select * from cte1