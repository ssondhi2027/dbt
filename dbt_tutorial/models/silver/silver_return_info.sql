with returns as (
    select 
        sales_id,
        product_sk,
        return_reason,
        refund_amount
    from {{ ref('bronze_returns') }}
),

products as (
    select 
        product_sk,
        category
    from {{ ref('bronze_product') }}
),

joined_query as (
    select 
        r.sales_id,
        r.refund_amount,
        r.return_reason,
        p.category
    from returns r
    join products p 
        on r.product_sk = p.product_sk
)

select
    return_reason,
    sum(refund_amount) as total_refunds
from joined_query
group by return_reason
order by total_refunds desc