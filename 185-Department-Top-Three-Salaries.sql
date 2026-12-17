# Write your MySQL query statement below
with ranked_Employees as(
    select 
    name,
    salary,departmentId,
    dense_rank() over(
        partition by departmentId
        order by salary desc
    ) as salary_rank
    from Employee
)
select 
d.name as Department,
r.name as Employee,
r.salary as Salary
from ranked_Employees r
inner join Department  d
on r.departmentId =d.id
where r.salary_rank <= 3;