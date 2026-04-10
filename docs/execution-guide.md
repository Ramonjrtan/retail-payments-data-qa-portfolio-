# Execution Guide

## Suggested execution order

1. Review source and expected output sheets in the sample workbook.
2. Execute source ingestion and staging checks.
3. Validate transformation rules.
4. Validate fact and dimension outputs.
5. Run reconciliation SQL checks.
6. Validate dashboard KPIs and filters.
7. Execute UAT scenarios with stakeholders.
8. Log defects and create summary report.

## How to use the tracker

Open:
`test-cases/Retail_Payments_Data_QA_Manual_Test_Case_Tracker.xlsx`

Update these columns during execution:
- Status
- Notes

Use the Summary tab to monitor:
- total executed
- pass/fail counts
- blocked tests
- module-level progress

## Evidence to capture

- SQL result screenshots or exports
- dashboard screenshots
- row counts and totals
- defect IDs
- stakeholder sign-off notes

Store sample proof inside the `evidence/` folder if you want to expand the repo further.
