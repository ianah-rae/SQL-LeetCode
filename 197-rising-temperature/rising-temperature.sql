-- Write your PostgreSQL query statement below
with rename as (
    select *,
        lag(temperature) over (order by recordDate) as prev_temp,
        lag(recordDate) over (order by recordDate) as prev_date
    from weather
)

select id as "Id"
from rename
where temperature > prev_temp and recordDate - prev_date = 1