-- Returns: name, display_email, status.
select 
    name,
    coalesce(email, 'N/A') as display_email,
    case 
        when deactivated_at is null then 'active'
        else 'inactive'
    end as status
from customers
where phone is not null
order by name asc;