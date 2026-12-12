-- Returns: customer_name, unique_products.
select
    customer_name,
    count(distinct product) as unique_products
from orders
group by customer_name
order by unique_products DESC,
         customer_name ASC NULLS LAST;