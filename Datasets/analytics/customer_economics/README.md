# Customer Economics Export

## File

`bq-results-20261129-175251-1795974788074.csv`

## Purpose

This 48-row export represents `analytics.customer_economics`. It summarizes monthly customer acquisition economics by channel.

## Schema

| Column | Description |
|---|---|
| `month` | Acquisition-cohort month. |
| `channel` | Acquisition channel. |
| `cost` | Advertising cost used in the cohort calculation. |
| `conversions` | Number of customer records in the grouped cohort. |
| `avg_ltv` | Average customer revenue for the cohort. |
| `cac` | Cost divided by conversions. |

Created by [Queries/customers_economics.sql](../../../Queries/customers_economics.sql).
