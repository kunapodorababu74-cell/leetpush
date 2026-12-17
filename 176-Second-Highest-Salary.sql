# Write your MySQL query statement below
with highest_salary as(
    select max(salary) as top_salary
    from Employee
)
select distinct max(salary) as SecondHighestSalary 
from Employee
where salary <(select top_salary from highest_salary);