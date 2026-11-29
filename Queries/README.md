# SQL Queries

This directory contains the Google BigQuery SQL scripts used to transform the raw datasets into analytical tables.

## Execution Order

| Step | File | Created object | Description |
|---|---|---|---|
| 1 | [revenue_spend.sql](revenue_spend.sql) | `analytics.revenue_spend` | Aggregates monthly revenue and advertising spend by channel. |
| 2 | [customers_economics.sql](customers_economics.sql) | `analytics.customer_economics` | Calculates monthly conversions, average LTV, and CAC. |
| 3 | [marketing_performance.sql](marketing_performance.sql) | `analytics.marketing_performance` | Joins revenue and customer economics and calculates ROAS and LTV:CAC. |

Execute the scripts against a BigQuery project that contains `raw_dataset.orders`, `raw_dataset.customers`, and `raw_dataset.ad_spend`. The scripts reference `analytics` tables and should be run in the order above.
