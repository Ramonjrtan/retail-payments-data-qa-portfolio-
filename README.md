# Retail Payments Data QA Portfolio

## End-to-End QA for Retail Payments Data, ETL, Reconciliation, and BI Reporting

This repository presents a stronger, recruiter-ready version of a **data QA portfolio** focused on **retail payments, transaction integrity, reconciliation, and reporting accuracy**.

It is designed to show how a Senior QA Engineer validates a transaction-heavy data platform from:

**source transactions → staging → transformation → warehouse → dashboard**

Instead of testing only whether a pipeline runs, this portfolio shows how QA checks whether the **numbers are correct, explainable, and trusted by the business**.

---

## Why this portfolio is strong

This repo now demonstrates:

- end-to-end validation of a retail payments data platform
- QA thinking for ETL, warehouse, reconciliation, and dashboard layers
- business-risk-based coverage for revenue, refunds, duplicates, and KPI mismatches
- sample SQL checks for reconciliation, data quality, incremental loads, and dashboard KPI validation
- structured manual test pack with module-based execution tracking
- realistic defect examples and summary reporting
- recruiter-friendly documentation that maps the portfolio to real-world SaaS, fintech, and payments QA work

---

## Business scenario

A retail platform captures:

- customer orders
- payment events
- refunds
- customer and product reference data

These records are processed into a warehouse and used for reporting by finance, operations, and leadership.

The QA objective is to ensure that:

- successful payments are included correctly
- failed or cancelled transactions do not inflate revenue
- refunds reduce net revenue correctly
- dashboards match warehouse outputs
- dimensions map correctly
- duplicate or bad records are detected early

---

## Architecture under test

```mermaid
flowchart LR
    A[Source Files / Source Systems\norders, payments, refunds, customers, products]
    B[Raw / Landing]
    C[Staging Validation]
    D[Transformation Rules]
    E[Warehouse Facts and Dimensions]
    F[Reconciliation Layer]
    G[BI Dashboard / KPI Reporting]
    H[Business Users\nFinance, Ops, Leadership]

    A --> B --> C --> D --> E --> F --> G --> H
```

---

## QA focus areas

### 1) Source and ingestion validation
- file arrival and naming checks
- schema and mandatory field validation
- replay and duplicate-file protection
- control totals and row counts

### 2) Staging and transformation validation
- source-to-staging completeness
- data type casting
- business rule enforcement
- refund and failed-payment logic
- cancellation handling

### 3) Warehouse validation
- fact-table grain checks
- dimension mapping
- surrogate key mapping
- duplicate prevention
- referential integrity

### 4) Reconciliation
- source vs warehouse counts
- source vs warehouse amount totals
- refund deduction validation
- net revenue validation
- dashboard vs SQL comparison

### 5) BI and UAT validation
- KPI card validation
- filters and drill-down checks
- business definition alignment
- finance and operations sign-off support

### 6) Data quality and risk coverage
- null mandatory keys
- duplicate business keys
- invalid amounts or statuses
- unexpected values and unsupported codes
- incremental load and rerun idempotency

---

## Repository structure

```text
retail-payments-data-qa-portfolio/
├── README.md
├── docs/
│   ├── acceptance-criteria.md
│   ├── architecture.md
│   ├── business-risks.md
│   ├── data-model.md
│   ├── defect-triage-guide.md
│   ├── execution-guide.md
│   ├── portfolio-positioning.md
│   ├── test-plan.md
│   ├── test-strategy.md
│   ├── traceability-matrix.md
│   └── uat-approach.md
├── defects/
│   └── sample-defects.md
├── evidence/
│   └── .gitkeep
├── examples/
│   └── example-queries.md
├── sample-data/
│   └── Retail_Payments_Sample_Data.xlsx
├── sql-validation/
│   ├── dashboard_kpi_validation.sql
│   ├── data_quality_checks.sql
│   ├── incremental_load_validation.sql
│   ├── reconciliation.sql
│   └── schema_validation.sql
├── test-cases/
│   └── Retail_Payments_Data_QA_Manual_Test_Case_Tracker.xlsx
└── test-report/
    └── test-summary-report.md
```

---

## Existing workbook assets included

### Sample data workbook
`sample-data/Retail_Payments_Sample_Data.xlsx`

Contains sheets such as:
- dashboard_expected
- source_customers
- source_products
- source_orders
- source_payments
- source_refunds
- expected_fact_sales
- anomaly_cases
- daily_expected

### Manual QA tracker
`test-cases/Retail_Payments_Data_QA_Manual_Test_Case_Tracker.xlsx`

Contains structured execution tabs for:
- source ingestion
- staging validation
- transformation rules
- fact and dimension validation
- reconciliation
- BI dashboard validation
- data quality
- performance and load
- security and access
- UAT and business validation
- end-to-end scenarios

This is already one of the strongest parts of the repo and has been retained.

---

## What makes this relevant to real jobs

This portfolio is especially relevant for roles involving:

- data QA
- ETL and warehouse validation
- payments and fintech systems
- BI and reporting validation
- transaction reconciliation
- SQL-heavy QA work
- UAT support for finance and operations reporting

It also maps well to environments using tools such as:

- SQL Server
- Snowflake
- dbt
- Power BI
- Sigma
- Azure DevOps
- Jira

---

## Recommended walkthrough order

If you are reviewing this as a recruiter or hiring manager, start here:

1. `docs/portfolio-positioning.md`
2. `docs/test-strategy.md`
3. `docs/business-risks.md`
4. `docs/traceability-matrix.md`
5. `sql-validation/reconciliation.sql`
6. `sql-validation/data_quality_checks.sql`
7. `test-cases/Retail_Payments_Data_QA_Manual_Test_Case_Tracker.xlsx`
8. `test-report/test-summary-report.md`

---

## Key value statement

This portfolio shows that QA for data platforms is not just checking tables or dashboards in isolation.

It is about validating whether the **business can trust the final numbers**.

That is especially important in **retail payments**, where issues such as duplicates, missed refunds, bad joins, incorrect status handling, or broken KPI logic can directly affect revenue reporting and business decisions.

---

## Disclaimer

This is a portfolio simulation created for demonstration and interview discussion. It reflects a realistic QA approach, sample artifacts, and practical validation logic, but it is not tied to a real production company dataset.
