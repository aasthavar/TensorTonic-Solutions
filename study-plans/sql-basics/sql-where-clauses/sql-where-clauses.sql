-- Returns: name, salary.
select
    name,
    salary
from employees
where salary > 70000 and department in ('Engineering', 'Marketing');
