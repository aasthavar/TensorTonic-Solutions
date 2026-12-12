-- Returns: username, session_count, activity_level, platform_type.
select
    username,
    session_count,
    case
        when session_count >= 50 then 'Power'
        when session_count >= 10 and session_count < 50 then 'Casual' 
        else 'Dormant'
    end as activity_level,
    case
        when platform in ('ios', 'android') then 'Mobile'
        when platform in ('web', 'desktop') then 'Desktop'
        else 'Other'
    end as platform_type
from user_sessions
order by 
    case activity_level
        when 'Power' then 1
        when 'Casual' then 2
        else 3
    end,
    username asc;