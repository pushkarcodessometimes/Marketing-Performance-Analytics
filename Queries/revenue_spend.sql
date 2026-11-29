create or replace table `analytics.revenue_spend` as

with revenue as(
  select 
  date_trunc(o.order_date,MONTH) as month,
  c.acquisition_channel as channel,
  sum(o.revenue) as revenue 
  from `raw_dataset.orders` o
  left join `raw_dataset.customers` c
  on o.customer_id=c.customer_id
  group by 1,2
),


spend as (
  select
  date_trunc(spend_date,MONTH) as month,
  channel,
  sum(spend) as ad_spend
  from `raw_dataset.ad_spend`
  group by 1,2
),


final as(
  select
   r.month,r.channel,r.revenue,s.ad_spend
   from revenue r
   left join spend s
   on r.month=s.month
   and r.channel=s.channel
)
select * from final;