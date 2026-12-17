# Write your MySQL query statement below
with Temperature_Change as (
    select
     id ,
     temperature,
     recordDate,
lag(temperature) over(
    order by recordDate
) as prev_temp,
lag(recordDate) over (
    order by recordDate
) as prev_date
from Weather )

select id 
from Temperature_Change 
where temperature > prev_temp
and datediff (recordDate, prev_date)=1;
