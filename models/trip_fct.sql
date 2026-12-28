with cte1 as(
    select 
    RIDE_ID,
    RIDEABLE_TYPE,
    date(to_timestamp(STARTED_AT)) as Trip_Date,
    START_STATION_ID,
    END_STATION_ID,
    MEMBER_CASUAL,
    TIMESTAMPDIFF( second  , to_timestamp(STARTED_AT) , to_timestamp(ENDED_AT))
    from {{ source('demosourcename', 'bike') }}
    where STARTED_AT != 'started_at'
)
select * from cte1