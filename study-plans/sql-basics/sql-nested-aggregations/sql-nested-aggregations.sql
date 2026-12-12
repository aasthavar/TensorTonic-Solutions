-- Returns: avg_daily_orders, avg_daily_revenue, busiest_day_orders.
with o as (
    select
        count(*) as total_orders,
        sum(amount) as total_revenue,
    from orders
    group by order_date
)

select
    round(avg(o.total_orders), 2) as avg_daily_orders,
    round(avg(o.total_revenue), 2) as avg_daily_revenue,
    max(o.total_orders) as busiest_day_orders
from o;