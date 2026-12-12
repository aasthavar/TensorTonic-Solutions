-- Returns: customer, order_count, total_spent.
with o as (
    select
        customer,
        count(*) as order_count,
        sum(amount) as total_spent
    from orders
    group by customer
    order by total_spent desc,
             customer asc
)

select
    o.customer,
    o.order_count,
    o.total_spent
from o
where o.order_count > 1;