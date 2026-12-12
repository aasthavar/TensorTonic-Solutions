-- Returns: username, referrer_name.
select 
    u1.username as username,
    coalesce(u2.username, 'organic') as referrer_name
from user_referrals as u1
left join user_referrals as u2
    on u1.referred_by = u2.id
order by username asc nulls last;