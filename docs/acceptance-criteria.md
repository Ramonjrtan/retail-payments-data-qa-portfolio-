# Acceptance Criteria

## Data pipeline acceptance

- valid files are ingested successfully
- invalid files are rejected or quarantined
- duplicate replays do not create duplicate downstream records

## Data quality acceptance

- mandatory business keys are populated
- duplicate transaction keys are detected
- unsupported values are rejected or flagged
- unexpected negative values are handled per rule

## Financial acceptance

- successful payments reconcile to gross revenue
- approved refunds reduce net revenue correctly
- failed or cancelled transactions do not inflate revenue
- dashboard totals match warehouse validation queries

## Warehouse acceptance

- fact table grain matches design
- dimensions join correctly to fact data
- unknown or missing reference values are handled per agreed approach

## UAT acceptance

- finance confirms revenue and refund metrics
- operations confirms counts and exception views
- KPI labels and business definitions are understandable
- no critical reporting mismatch remains open
