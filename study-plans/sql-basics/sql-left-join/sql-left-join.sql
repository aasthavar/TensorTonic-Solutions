-- Returns: name, city, total_spent.
select
    c.name,
    c.city,
    coalesce(sum(amount), 0) as total_spent
from customers as c
left join orders as o
    on o.customer_id = c.id
group by c.id,c.name,c.city
order by total_spent desc,
         name asc nulls last;