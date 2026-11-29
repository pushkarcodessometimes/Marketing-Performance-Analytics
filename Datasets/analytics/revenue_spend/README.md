# Revenue and Spend Export

## File

`job_rRZtYUR2BR36el0gko2Q7BjKjKn3.csv`

## Purpose

This 48-row export represents `analytics.revenue_spend`. It combines monthly order revenue with monthly advertising spend by acquisition channel.

## Schema

| Column | Description |
|---|---|
| `month` | Month representing the reporting period. |
| `channel` | Acquisition or advertising channel. |
| `revenue` | Sum of order revenue for the month and channel. |
| `ad_spend` | Sum of advertising spend for the month and channel. |

Created by [Queries/revenue_spend.sql](../../../Queries/revenue_spend.sql).
