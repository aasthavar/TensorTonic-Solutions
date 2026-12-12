-- Returns: month, revenue, prev_revenue, revenue_change.
select
    m.month,
    revenue,
    lag(revenue, 1, 0) over(
        order by m.month, m.id
    ) as prev_revenue,
    revenue - lag(revenue, 1, 0) over(
        order by m.month, m.id
    ) as revenue_change
from monthly_revenue m
order by m.month asc,
         m.id asc;