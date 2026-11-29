create or replace table `analytics.marketing_performance` as 


with marketing_performance as(
  select
  rs.month,
  rs.channel,
  rs.revenue,
  rs.ad_spend,
  ce.avg_ltv,
  ce.cac,
  ce.conversions,
  safe_divide(rs.revenue,rs.ad_spend) as roas,
  safe_divide(avg_ltv,cac) as ltv_cac
  from `analytics.revenue_spend` rs  
  left join`analytics.customer_economics` ce
  on rs.channel = ce.channel
  and rs.month = ce.month
  where rs.channel != 'Email'
  order by 1,2 

)
select * from marketing_performance