# Marketing-Performance-Analytics
SQL-based Marketing Performance Analysis project using Google BigQuery to analyze marketing data, identify performance trends, and generate actionable insights, with an interactive Looker Studio dashboard for data visualization.
# Marketing Performance Analytics

SQL-based marketing performance analysis using Google BigQuery to examine revenue, advertising spend, customer economics, and channel efficiency. The project produces analysis-ready tables and exports that can be visualized in an interactive Looker Studio dashboard.

## Project Overview

The analysis combines customer acquisition, order revenue, and daily advertising spend data for 2025. It creates three analytical views:

- Revenue and advertising spend by month and acquisition channel.
- Customer lifetime value and customer acquisition cost by month and channel.
- Overall and channel-level marketing performance metrics, including ROAS and LTV:CAC.

The repository contains the source CSV datasets, BigQuery SQL scripts, exported BigQuery results, and the final PDF report.

## Repository Structure

| Path | Purpose |
|---|---|
| [Datasets/](Datasets/README.md) | Raw source data and BigQuery exports. |
| [Queries/](Queries/README.md) | SQL scripts that create the analytical tables. |
| [Results/](Results/README.md) | Final dashboard or report output. |

## Data Lineage

```text
raw_dataset/customers.csv
raw_dataset/orders.csv
raw_dataset/ad_spend.csv
        |
        v
analytics.revenue_spend
analytics.customer_economics
        |
        v
analytics.marketing_performance
        |
        v
Looker Studio dashboard / PDF report
```

The supporting export [Datasets/analytics/mer_view/](Datasets/analytics/mer_view/README.md) summarizes overall monthly revenue, spend, and MER.

## Key Metrics

| Metric | Definition |
|---|---|
| Revenue | Total order revenue attributed to each acquisition channel. |
| Ad spend | Advertising spend for the corresponding month and channel. |
| ROAS | Revenue divided by advertising spend. |
| Customer lifetime value (LTV) | Average revenue associated with customers acquired in a month and channel. |
| Customer acquisition cost (CAC) | Advertising spend divided by the number of conversions in the acquisition cohort. |
| LTV:CAC | Average LTV divided by CAC. |
| MER | Total revenue divided by total advertising spend across channels. |

`SAFE_DIVIDE` is used in the SQL where a denominator may be zero or missing. The project excludes Email from the final channel-performance table to focus on paid acquisition channels.

## SQL Execution

Run the scripts in BigQuery in this order:

1. [Queries/revenue_spend.sql](Queries/revenue_spend.sql)
2. [Queries/customers_economics.sql](Queries/customers_economics.sql)
3. [Queries/marketing_performance.sql](Queries/marketing_performance.sql)

Each script uses `CREATE OR REPLACE TABLE` and writes to the `analytics` dataset. Update the dataset names if the project uses a different BigQuery dataset.

Example execution sequence:

```sql
-- Execute in BigQuery
-- 1. revenue_spend.sql
-- 2. customers_economics.sql
-- 3. marketing_performance.sql
```

## Datasets

The raw data consists of 1,000 rows in each of the three source exports:

- [customers](Datasets/raw_dataset/customers/README.md): customer IDs, first-order dates, and acquisition channels.
- [orders](Datasets/raw_dataset/orders/README.md): order IDs, customers, order dates, and revenue.
- [ad_spend](Datasets/raw_dataset/ad_spend/README.md): daily advertising spend by channel.

The [analytics dataset exports](Datasets/analytics/README.md) contain 2025 monthly outputs produced from these sources.

## Dashboard and Report

The final report is available at [Results/Marketing_Performance.pdf](Results/Marketing_Performance.pdf). It presents the marketing analysis in a presentation-ready format.

Looker Studio should use `analytics.marketing_performance` as the primary paid-channel table. Use `analytics.revenue_spend`, `analytics.customer_economics`, or the MER export for supporting views and trend analysis.

## Technology

- Google BigQuery
- SQL
- Google Looker Studio
- CSV exports
- PDF reporting
