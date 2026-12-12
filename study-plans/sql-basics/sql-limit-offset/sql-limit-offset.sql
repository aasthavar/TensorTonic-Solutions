-- Returns: product, revenue, sale_date.
select
    product,
    revenue,
    sale_date
from sales
order by revenue desc nulls last,
         date(sale_date) asc nulls last
limit 3 offset 1;