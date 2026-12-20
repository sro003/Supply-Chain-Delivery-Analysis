# Supply-Chain-Delivery-Analysis
End-to-end analytics project investigating why e-commerce orders arrive late and where logistics performance can improve

## Business question
Which regions, sellers and product characteristics are associated with delivery delays, and how much do shipping costs vary across them?

## Data
E-commerce orders (Sept 2016 – Sept 2018), ~127K orders across customers, orders, items, payments and products. Delivery timestamps are only available in the train split (~89K orders), so delivery-delay analysis uses that subset; the test split is used for non-delivery analyses.
Source: Kaggle, "Ecommerce Order & Supply Chain Dataset".
License: CC BY-NC-SA 4.0. Raw data is not included in this repository.

## Planned stack
Python · SQL · Snowflake · dbt · Airflow · Power BI

## Status
- [x] Repository setup
- [ ] Data exploration (SQL)
- [ ] Ingestion into Snowflake
- [ ] Transformation with dbt (staging → marts)
- [ ] Orchestration with Airflow
- [ ] Power BI dashboard
- [ ] Findings and recommendations
