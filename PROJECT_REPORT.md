# Project Report: Customer Support Analytics & MIS Reporting

## Executive summary
This portfolio case study uses a synthetic customer support dataset to demonstrate operational MIS reporting. It focuses on ticket workload, status, response time, resolution time, SLA attainment, customer satisfaction, channels, categories, and agent workload.

## Dataset profile
- Records: 3,000 simulated tickets
- Period: 2025 calendar year
- Grain: One row per support ticket
- Ticket IDs: 3,000 unique IDs
- Duplicate Ticket IDs: 0

## KPI results
| KPI | Result |
|---|---:|
| Total Tickets | 3,000 |
| Resolved Tickets | 2,299 |
| Pending Tickets | 386 |
| Open Tickets | 315 |
| Average Resolution Time (resolved only) | 21.65 hours |
| Average First Response Time | 2.07 hours |
| Average CSAT (rated tickets) | 4.06 / 5 |
| SLA Attainment (resolved only) | 90.65% |

## Key observations
- Account & Login is the highest-volume ticket category in the generated dataset.
- Email is the most-used support channel in the generated dataset.
- Open and Pending tickets represent unresolved workload.
- SLA attainment is measured only among resolved tickets.
- Agent comparisons should consider priority and case mix rather than ticket counts alone.

## Data quality and method
Ticket IDs are checked for uniqueness. Resolution time and CSAT are expected to be blank for unresolved tickets. The analysis separates resolved-ticket metrics from overall ticket volume to avoid misleading averages.

## SQL reporting coverage
The PostgreSQL query file covers overall KPIs, monthly ticket volume and status, category analysis, agent performance, SLA performance by priority, channel analysis, and unresolved backlog.

## Recommendations
1. Review high-volume complaint categories and prepare repeatable responses or self-service guidance.
2. Monitor Open and Pending backlog, prioritizing Urgent and High tickets.
3. Review SLA misses by priority and support channel.
4. Compare agent performance using resolution time, CSAT, ticket priority, and case complexity.
5. Track first response and resolution time as separate service measures.

## Limitations and disclosure
All tickets, customers, agents, and results are simulated for portfolio practice. They do not represent a real organization or real customer records. SQL scripts are prepared for PostgreSQL; do not claim database execution unless run and verified in a PostgreSQL environment.
