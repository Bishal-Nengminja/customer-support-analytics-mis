# Customer Support Analytics & MIS Reporting

## Project overview
A simulated customer support operations reporting project that tracks ticket volume, status, resolution speed, customer satisfaction, agent workload, and SLA performance.

## Business questions
1. How many support tickets were received?
2. What proportion of tickets are resolved, open, or pending?
3. Which complaint categories generate the most tickets?
4. How quickly are tickets receiving a first response and resolution?
5. How is SLA attainment performing by priority?
6. How does workload vary by agent and channel?

## Tools
- Python / pandas for dataset generation and validation
- PostgreSQL SQL for business reporting queries
- Excel workbook for summary reporting and dashboard charts
- CSV and Markdown for project assets and documentation

## Files
- `customer_support_tickets.csv` — simulated ticket-level dataset
- `Customer_Support_Analytics_Report.xlsx` — multi-sheet workbook and dashboard
- `customer_support_dashboard_preview.png` — dashboard preview
- `customer_support_analysis.sql` — PostgreSQL reporting queries
- `monthly_ticket_summary.csv` — monthly trend
- `category_summary.csv` — category analysis
- `agent_performance_summary.csv` — agent performance summary
- `channel_summary.csv` — channel analysis
- `sla_performance_summary.csv` — SLA summary
- `data_quality_report.csv` — data checks
- `data_dictionary.md` — field definitions
- `business_findings.md` — management findings and recommendations

## Data quality notes
Unresolved tickets intentionally have blank resolution time, resolved date, and CSAT. These blanks are expected by design. No personal or real customer data is used.

## Portfolio disclosure
All records are synthetic and created for educational and portfolio demonstration. They are not sourced from or associated with an actual employer.
