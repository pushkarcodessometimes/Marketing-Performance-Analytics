create or replace table `analytics.customer_economics` as 


with customer_value as(
  select
  date_trunc(c.first_order_date, MONTH ) as month,
  c.acquisition_channel as channel,
  c.customer_id,
  sum(o.revenue) as customer_revenue
  from `raw_dataset.customers` c
   left join `raw_dataset.orders` o 
   on c.customer_id=o.customer_id
   group by 1,2,3

),

customer_cost as (
  select
  date_trunc(c.first_order_date,MONTH) as month,
  c.acquisition_channel as channel,
  sum(s.spend) as spend,
  count(*) as conversions
  from `raw_dataset.customers` c 
  left join `raw_dataset.ad_spend` s 
  on c.acquisition_channel=s.channel
  and c.first_order_date=s.spend_date
  group by 1,2
  order by 1
),

final as (
  select 
  cv.month,
  cv.channel,
  cc.spend as cost,
  cc.conversions,
  avg(cv.customer_revenue) as avg_ltv,
  safe_divide(cc.spend,cc.conversions) as cac
  from customer_value cv
  left join customer_cost cc
  on cv.channel=cc.channel
  and cv.month=cc.month
  group by 1,2,3,4
  order by 1
)
select * from final