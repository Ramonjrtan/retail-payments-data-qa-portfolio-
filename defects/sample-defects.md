# Sample Defects

## DF-001 Duplicate Transactions Inflate Revenue

**Severity:** Critical  
**Area:** Warehouse / Reconciliation  
**Summary:** Duplicate fact rows were created after a replayed ingestion file was processed.

### Symptoms
- warehouse revenue exceeded source payment totals
- duplicate order keys found in fact table
- dashboard KPI overstated daily revenue

### Suspected Root Cause
Replay logic did not enforce idempotent handling for a previously processed file.

### Recommended Fix
- enforce file-level deduplication
- add load audit validation before processing
- block duplicate business grain in fact table

---

## DF-002 Refunds Not Deducted from Net Revenue

**Severity:** Critical  
**Area:** Transformation / KPI Logic  
**Summary:** Approved refunds were present in source data but were not deducted in the net revenue KPI.

### Symptoms
- net revenue matched gross revenue
- refund totals visible in source but absent in final metric
- finance dashboard overstated earnings

### Suspected Root Cause
Transformation logic excluded approved refunds from deduction rule.

### Recommended Fix
- update transformation logic to subtract approved refunds
- add daily reconciliation check for gross minus refunds equals net
- add KPI regression coverage

---

## DF-003 Missing Product Mapping Routes Records Incorrectly

**Severity:** High  
**Area:** Dimension Mapping  
**Summary:** Some sales records used unmapped product IDs and were routed incorrectly in category reporting.

### Symptoms
- records missing from expected category totals
- product breakdown in dashboard did not match raw source review

### Suspected Root Cause
New product code was not loaded to dimension before fact processing.

### Recommended Fix
- load dimension before fact build
- route missing keys to defined unknown member if required by design
- add pre-load referential integrity check

---

## DF-004 BI Date Filter Changes KPI Cards but Not Drill-Down Grid

**Severity:** Medium  
**Area:** BI Validation  
**Summary:** Applying a dashboard date filter updates top KPI cards, but detailed drill-down grid retains previous totals.

### Symptoms
- summary and detail sections show different values for same period
- issue reproducible across multiple date ranges

### Suspected Root Cause
One visual uses a stale dataset or inconsistent filter binding.

### Recommended Fix
- align visuals to same semantic model and filter context
- add regression test for filter consistency
