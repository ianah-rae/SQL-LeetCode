-- Write your PostgreSQL query statement below
 with big_countries as (
select
    name,
    population,
    area
from world 
where area >= 3000000
or population >=25000000
 )

select *
from big_countries