# Architecture Under Test

## Purpose

This document explains the logical data flow being validated in this portfolio.

## Flow

1. Source systems generate orders, payments, refunds, and reference data.
2. Files or extracts land in a raw zone.
3. Data is loaded into staging tables.
4. Transformations apply business rules.
5. Curated warehouse objects are built.
6. BI dashboards consume validated warehouse outputs.
7. Business users review KPIs for decision-making.

## Main entities

### Source entities
- source_orders
- source_payments
- source_refunds
- source_customers
- source_products

### Curated outputs
- fact_sales
- dim_customer
- dim_product
- revenue KPI datasets
- dashboard summary outputs

## Key QA concerns by layer

### Raw / Landing
- missing files
- duplicate file replay
- invalid schema
- partial delivery

### Staging
- null required keys
- incorrect type conversion
- row loss
- unexpected value transformation

### Transformation
- failed payments included as revenue
- refunds not reducing net revenue
- cancelled orders included in facts
- duplicate business keys not handled

### Warehouse
- duplicate facts
- wrong fact grain
- broken joins to dimensions
- incorrect surrogate key mapping

### BI
- KPI totals not matching SQL
- wrong filter behavior
- inconsistent drill-down totals
- business labels not matching real definitions

## Success condition

The platform is considered acceptable when the final KPIs are traceable, reconcilable, and consistent with documented business rules.
