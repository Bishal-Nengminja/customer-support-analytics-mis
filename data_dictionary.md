# Data Dictionary — Customer Support Tickets

## Dataset profile
- Dataset type: Synthetic / simulated
- Period: 2025 calendar year
- Grain: One row per customer support ticket
- Records: 3,000

## Fields
| Field | Description |
|---|---|
| Ticket ID | Unique ticket identifier |
| Created Date | Date and time ticket was created |
| Resolved Date | Resolution timestamp; blank when unresolved |
| Channel | Contact channel |
| Priority | Ticket priority |
| Category | Main complaint category |
| Support Team | Team responsible for the category |
| Assigned Agent | Assigned support agent |
| Status | Resolved, Pending, or Open |
| First Response (Hours) | Hours to first response |
| Resolution Time (Hours) | Hours to resolution; blank for unresolved |
| SLA Target (Hours) | Target resolution time for the priority |
| SLA Met | Whether resolved within the SLA target |
| Customer Satisfaction (1-5) | Customer rating; blank for unresolved |
| Customer ID | Simulated customer identifier |
| Created Month | Month derived from Created Date |
| Created Year | Year derived from Created Date |

## Important interpretation
Missing resolution time and CSAT for Open/Pending tickets are intentional and should not be treated as data-quality defects.
