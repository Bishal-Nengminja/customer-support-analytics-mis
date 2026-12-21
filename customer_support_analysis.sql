-- Customer Support Analytics & MIS Reporting
-- SQL dialect: PostgreSQL
-- Dataset: customer_support_tickets.csv
-- Import the CSV into a table named customer_support_tickets.
-- Dates are stored as timestamps; empty numeric values should load as NULL.

-- 1. Overall KPI summary
SELECT
    COUNT(*) AS total_tickets,
    COUNT(*) FILTER (WHERE status = 'Resolved') AS resolved_tickets,
    COUNT(*) FILTER (WHERE status = 'Open') AS open_tickets,
    COUNT(*) FILTER (WHERE status = 'Pending') AS pending_tickets,
    ROUND(AVG("Resolution Time (Hours)") FILTER (WHERE status = 'Resolved')::numeric, 2)
        AS avg_resolution_hours,
    ROUND(AVG("Customer Satisfaction (1-5)")::numeric, 2) AS avg_csat
FROM customer_support_tickets;

-- 2. Monthly ticket volume and status
SELECT
    TO_CHAR("Created Date", 'YYYY-MM') AS created_month,
    COUNT(*) AS total_tickets,
    COUNT(*) FILTER (WHERE status = 'Resolved') AS resolved,
    COUNT(*) FILTER (WHERE status = 'Pending') AS pending,
    COUNT(*) FILTER (WHERE status = 'Open') AS open
FROM customer_support_tickets
GROUP BY 1
ORDER BY 1;

-- 3. Complaint category analysis
SELECT
    category,
    COUNT(*) AS ticket_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS ticket_share_pct
FROM customer_support_tickets
GROUP BY category
ORDER BY ticket_count DESC;

-- 4. Agent performance
SELECT
    "Assigned Agent" AS agent,
    COUNT(*) AS assigned_tickets,
    COUNT(*) FILTER (WHERE status = 'Resolved') AS resolved_tickets,
    ROUND(AVG("Resolution Time (Hours)") FILTER (WHERE status = 'Resolved')::numeric, 2)
        AS avg_resolution_hours,
    ROUND(AVG("Customer Satisfaction (1-5)")::numeric, 2) AS avg_csat
FROM customer_support_tickets
GROUP BY "Assigned Agent"
ORDER BY resolved_tickets DESC;

-- 5. SLA performance by priority
SELECT
    priority,
    COUNT(*) FILTER (WHERE status = 'Resolved') AS resolved_tickets,
    COUNT(*) FILTER (WHERE status = 'Resolved' AND "SLA Met" = TRUE) AS sla_met_tickets,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE status = 'Resolved' AND "SLA Met" = TRUE)
        / NULLIF(COUNT(*) FILTER (WHERE status = 'Resolved'), 0), 2
    ) AS sla_met_pct
FROM customer_support_tickets
GROUP BY priority
ORDER BY CASE priority
    WHEN 'Urgent' THEN 1 WHEN 'High' THEN 2 WHEN 'Medium' THEN 3 ELSE 4 END;

-- 6. Channel analysis
SELECT
    channel,
    COUNT(*) AS ticket_count,
    ROUND(AVG("First Response (Hours)")::numeric, 2) AS avg_first_response_hours
FROM customer_support_tickets
GROUP BY channel
ORDER BY ticket_count DESC;

-- 7. Open and pending backlog
SELECT
    status,
    priority,
    COUNT(*) AS backlog_tickets
FROM customer_support_tickets
WHERE status IN ('Open', 'Pending')
GROUP BY status, priority
ORDER BY status, priority;
