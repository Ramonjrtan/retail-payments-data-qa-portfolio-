# Sample Defects

## DF-001 Duplicate Transactions

Severity: High

Description: Duplicate records caused inflated revenue

Root Cause: Missing deduplication

Resolution: Added uniqueness constraint

---

## DF-002 Refund Not Deducted

Severity: Critical

Description: Refunds not included in net revenue

Impact: Incorrect KPI

Resolution: Fixed aggregation logic
