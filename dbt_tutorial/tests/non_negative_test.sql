{# select*from{{source('source','fact_sales')}}where amount>=0  #}
select * from {{  ref('bronze_sales') }} where gross_amount >= 0 and net_amount < 0