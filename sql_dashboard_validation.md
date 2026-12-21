# Project 02 — SQL & Dashboard Validation

## Validation status
The generated dataset was independently re-read and checked against the dashboard KPI definitions.

## Dataset checks
- Records: 3,000
- Unique Ticket IDs: 3,000
- Duplicate Ticket IDs: 0
- Status counts: {'Resolved': 2299, 'Pending': 386, 'Open': 315}
- Resolved tickets: 2,299
- Average resolution time for resolved tickets: 21.65 hours
- Average first response time: 2.07 hours
- Average CSAT: 4.06/5
- SLA attainment among resolved tickets: 90.65%
- Unresolved tickets with a resolution time: 0
- Resolved tickets missing a resolution time: 0
- Negative resolution time values: 0

## SQL review
The SQL file contains queries for:
- Overall KPI summary
- Monthly ticket volume and status
- Complaint category analysis
- Agent performance
- SLA performance by priority
- Channel analysis
- Open and pending backlog

## Important execution note
The SQL is written for PostgreSQL. CSV column names contain spaces, so they are quoted in SQL. The CSV must be imported with the exact column names into a table named `customer_support_tickets`. The boolean `SLA Met` column should be imported as BOOLEAN, and blank values should be NULL.

## Dashboard interpretation notes
- SLA attainment is calculated only over resolved tickets.
- Average resolution time is calculated only over resolved tickets.
- CSAT is available only for resolved tickets in this synthetic dataset.
- Open and Pending tickets are not treated as failed SLA automatically because their SLA status is not modelled as overdue.
- Agent comparisons should account for ticket priority and case mix.
