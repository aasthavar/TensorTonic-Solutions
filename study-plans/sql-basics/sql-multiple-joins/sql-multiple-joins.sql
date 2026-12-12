-- Returns: username, experiment_name, variant, revenue.
select
    u.username,
    e.experiment_name,
    e.variant,
    c.revenue
from users as u
inner join experiment_assignments as e
    on u.id = e.user_id
inner join conversions as c
    on u.id = c.user_id
order by e.experiment_name asc nulls last,
         c.revenue desc nulls last,
         u.username asc nulls last;
