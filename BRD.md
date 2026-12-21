# Business Requirements Document (BRD)
## Project 02: Customer Support Analytics & MIS Reporting

### 1. Project purpose
Build a simulated customer support reporting solution to monitor ticket volume, ticket status, response and resolution speed, SLA attainment, channel mix, category demand, and agent workload.

### 2. Business problem
Customer support managers need a consistent operational view of incoming tickets, unresolved workload, response performance, and service quality. Ticket-level records are difficult to manage without summary reporting.

### 3. Objectives
- Monitor total tickets and status distribution.
- Measure average first response and resolution time.
- Track SLA attainment by priority.
- Identify high-volume complaint categories and contact channels.
- Compare agent workload and service outcomes using multiple measures.
- Provide management findings and reporting recommendations.

### 4. Stakeholders
- Customer Support Manager
- MIS / Reporting Executive
- Operations Manager
- Team Leaders
- Quality Assurance

### 5. Scope
**In scope**
- Create a synthetic ticket-level dataset for portfolio practice.
- Validate ticket identifiers and expected missing-value patterns.
- Produce monthly, category, channel, agent, and SLA summaries.
- Prepare PostgreSQL reporting queries.
- Produce an Excel reporting workbook, dashboard preview, and documentation.

**Out of scope**
- Real customer data or real company service records.
- Integration with a live ticketing platform.
- Automated SLA notifications or workforce scheduling.
- Claiming simulated results as actual company performance.

### 6. Key business questions
1. How many tickets were received and how many remain open or pending?
2. Which categories generate the highest ticket volume?
3. Which channels receive the most tickets?
4. What are average first response and resolution times?
5. What percentage of resolved tickets met the SLA target?
6. How does workload and service performance vary across agents?

### 7. KPI definitions
| KPI | Definition |
|---|---|
| Total Tickets | Count of Ticket ID |
| Resolved Tickets | Count where Status = Resolved |
| Open / Pending | Counts by respective status |
| Average First Response | Mean first-response hours |
| Average Resolution Time | Mean resolution hours for resolved tickets |
| SLA Attainment | Resolved tickets meeting SLA / all resolved tickets |
| Average CSAT | Mean customer satisfaction for records with a rating |

### 8. Dataset and data rules
The project uses a synthetic dataset of 3,000 simulated tickets across 2025. Open and Pending tickets intentionally have blank Resolved Date, Resolution Time, and CSAT. Those blanks are expected, not data defects.

### 9. Acceptance criteria
- Ticket IDs are unique.
- Dataset assumptions and synthetic status are clearly documented.
- KPI formulas use appropriate denominators.
- SLA attainment is calculated only for resolved tickets.
- SQL queries cover core management reporting questions.
- Dashboard and findings are consistent with the dataset.
- No simulated data is represented as real company data.

### 10. Assumptions and risks
- All ticket, customer, and agent records are fictional.
- Simulated performance patterns are illustrative, not industry benchmarks.
- Agent comparisons must consider ticket priority and complexity.
- SQL is PostgreSQL-oriented; actual database execution must be confirmed separately.
