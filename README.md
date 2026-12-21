# Supply-Chain-Delivery-Analysis
End-to-end analytics project investigating why e-commerce orders arrive late and where logistics performance can improve

## Business question
Which regions, sellers and product characteristics are associated with delivery delays, and how much do shipping costs vary across them?

## Data
E-commerce orders (Sept 2016 – Sept 2018), ~127K orders across customers, orders, items, payments and products. Delivery timestamps are only available in the train split (~89K orders), so delivery-delay analysis uses that subset; the test split is used for non-delivery analyses.
Source: Kaggle, "Ecommerce Order & Supply Chain Dataset".
License: CC BY-NC-SA 4.0. Raw data is not included in this repository.

## Dataset limitations
- `test` has no delivery dates or order status, so delivery analyses use `train` only.
- `products` has one row per sold item (not a catalog): `product_id` repeats.
- `customer_id` is unique per order, so it counts customer records, not people.

## Planned stack
Python · SQL · Snowflake · dbt · Airflow · Power BI

## Status
- [x] Repository setup
- [x] Data exploration (SQL)
### Key findings so far
- **6.41%** of delivered orders arrived after the estimated date.
- Average delivery time: **12.4 days** from purchase.
- The 5 states with the highest share of late orders are all in the
  northeast of Brazil (AL, MA, SE, PI, CE).
- Shipping accounts for **~13%** of total sales value (median per item: 22%;
  the per-item average of 83% is inflated by a long right tail).
  
- [ ] Ingestion into Snowflake
- [ ] Transformation with dbt (staging → marts)
- [ ] Orchestration with Airflow
- [ ] Power BI dashboard
- [ ] Findings and recommendations
