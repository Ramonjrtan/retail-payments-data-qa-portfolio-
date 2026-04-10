# Data Model Overview

## Objective

Provide a simple model overview for the retail payments warehouse validation scope.

## Conceptual model

### Fact table
**fact_sales**

Expected grain:
- one row per successful paid order line or approved sales transaction, based on agreed business design

Typical fields:
- order_id
- order_date
- customer_key
- product_key
- channel
- region
- gross_amount
- refund_amount
- net_revenue
- payment_method
- payment_status

### Dimensions
**dim_customer**
- customer_key
- customer_id
- customer_name
- customer_segment
- region

**dim_product**
- product_key
- product_id
- product_name
- category
- active_flag

## Core QA checks

### Grain validation
- confirm fact table is loaded at the intended level
- detect duplicate business keys

### Key mapping
- verify customer_id and product_id map to correct surrogate keys
- verify missing references are handled per design

### Financial logic
- gross revenue includes only valid successful payments
- refunds reduce net revenue correctly
- failed or cancelled transactions do not overstate revenue

### Reporting alignment
- dashboard totals match validated SQL results
- grouped views by region, channel, category, or date are consistent

## Example business questions
- What is net revenue by day?
- How many successful orders were processed?
- Which channel generated the highest revenue?
- Are refund amounts reflected correctly in the dashboard?
- Do finance and operations users see the same trusted totals?
