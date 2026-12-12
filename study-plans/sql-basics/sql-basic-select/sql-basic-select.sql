-- Returns: name, category, inventory_value.
select 
    product_name as name,
    category,
    case 
        when unit_price is NULL then null
        when units_in_stock is NULL then null
        else unit_price*units_in_stock
    end as inventory_value
from products;