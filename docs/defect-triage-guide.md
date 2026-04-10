# Defect Triage Guide

## Severity guidance

### Critical
Issue causes major financial or reporting risk.

Examples:
- revenue overstated or understated materially
- refunds not applied correctly
- dashboard KPI showing wrong executive values
- unauthorized access to sensitive data

### High
Major functional problem with important business impact.

Examples:
- duplicate records detected in fact table
- incorrect dimension mapping for active reporting
- failed payments included in revenue

### Medium
Important but manageable issue with workaround or limited scope.

Examples:
- incorrect label or tooltip on dashboard
- non-critical drill-down mismatch in secondary report
- delayed non-critical refresh warning

### Low
Cosmetic or low-risk issue.

Examples:
- wording improvement
- formatting issue in documentation

## Triage questions

- Does the issue affect reported revenue?
- Does the issue change a KPI visible to business users?
- Is the issue isolated or systematic?
- Is the issue caused by source data, transformation logic, or reporting?
- Can the business still trust the current output?
