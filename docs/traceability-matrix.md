# Traceability Matrix

| Business Risk / Requirement | Example Validation Area | Example Test Modules | Example SQL / Artifact |
|---|---|---|---|
| Duplicate transactions must not inflate revenue | Uniqueness and fact grain validation | 10, 40, 50, 70, 110 | `sql-validation/data_quality_checks.sql` |
| Successful payments must reconcile to warehouse revenue | Source vs warehouse amount validation | 30, 50, 110 | `sql-validation/reconciliation.sql` |
| Refunds must reduce net revenue correctly | Transformation and KPI validation | 30, 50, 60, 100 | `sql-validation/dashboard_kpi_validation.sql` |
| Failed or cancelled transactions must not appear as billable sales | Business rule validation | 30, 40, 110 | `sql-validation/reconciliation.sql` |
| Dashboard KPIs must match backend validated values | BI validation and UAT | 60, 100 | `sql-validation/dashboard_kpi_validation.sql` |
| Required customer and product mappings must remain valid | Fact and dimension mapping | 40, 70 | `sql-validation/schema_validation.sql` |
| Incremental loads and reruns must remain idempotent | Batch rerun / replay validation | 10, 20, 80, 110 | `sql-validation/incremental_load_validation.sql` |
| Sensitive data must not be exposed to unauthorized roles | Security and access control | 90 | Manual role/access validation |
