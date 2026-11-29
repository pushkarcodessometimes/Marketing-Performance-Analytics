# Datasets

This directory contains the source data and exported analytical results used in the marketing performance project.

## Directory Structure

| Directory | Description |
|---|---|
| [raw_dataset/](raw_dataset/README.md) | Original CSV exports used as the BigQuery source tables. |
| [analytics/](analytics/README.md) | Monthly BigQuery query outputs and dashboard-supporting exports. |

## Data Flow

1. Load the three files in `raw_dataset/` into BigQuery tables.
2. Run the scripts in [../Queries/](../Queries/README.md) to build the `analytics.revenue_spend`, `analytics.customer_economics`, and `analytics.marketing_performance` tables.
3. Use the exports in `analytics/` or directly connect BigQuery tables to Looker Studio.

All source and exported values correspond to the 2025 reporting year. Analytics exports are ordered by month and channel where applicable.
