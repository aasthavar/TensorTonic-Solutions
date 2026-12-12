-- Returns: account, txn_date, amount, running_total.
select
    account, 
    txn_date,
    amount,
    sum(amount) over(
    partition by account
    order by txn_date, id
    rows between unbounded preceding and current row
    ) as running_total
from transactions
order by account asc,
         date(txn_date) asc,
         id asc;