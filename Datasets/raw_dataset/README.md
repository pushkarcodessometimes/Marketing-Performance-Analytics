# Raw Datasets

The `raw_dataset` directory contains the original CSV exports loaded into the BigQuery `raw_dataset` dataset.

| Folder | File | BigQuery table | Purpose |
|---|---|---|---|
| [orders/](orders/README.md) | `job_Wmwg62jf3ErzsgLMKWZbOjYZKL0o.csv` | `raw_dataset.orders` | Order-level revenue transactions. |
| [customers/](customers/README.md) | `job_buFgW0Nh32v-uNIhXus0oS0bN3Ql.csv` | `raw_dataset.customers` | Customer acquisition attributes. |
| [ad_spend/](ad_spend/README.md) | `job_oOShZLkhPZ1GuCwJtPpWvEexG1UE.csv` | `raw_dataset.ad_spend` | Daily channel advertising spend. |

## Relationships

- `orders.customer_id` joins to `customers.customer_id`.
- `customers.acquisition_channel` joins to `ad_spend.channel`.
- Customer first-order date is used to create monthly acquisition cohorts.
- Order dates and advertising dates are truncated to month in the analytical SQL.
