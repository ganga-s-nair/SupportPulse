-- ============================================================
-- Project: SupportPulse - IT Service Desk Analytics
-- Author: Ganga Santhosh Nair
-- Database: PostgreSQL
-- Dataset: 3,000 synthetic IT helpdesk tickets
-- Analysis Period: 2025 ticket creation cohort
-- ============================================================
-- Objective:
-- Analyse IT service desk performance, ticket demand,
-- SLA compliance, resolution efficiency and backlog.
-- ============================================================


i was by
--get the first 10 rows/tickets from the table
SELECT *
FROM helpdesk_tickets
LIMIT 10;

-- Calculate the total number of tickets (rows)
SELECT COUNT(*) AS total_tickets
FROM helpdesk_tickets;


--get the priority list of tickets
SELECT
    priority,
    COUNT(*) AS ticket_count
FROM helpdesk_tickets
GROUP BY priority
ORDER BY ticket_count DESC;


--get the status of tickets
SELECT
    status,
    COUNT(*) AS ticket_count
FROM helpdesk_tickets
GROUP BY status
ORDER BY ticket_count DESC;



-- Analyse SLA performance for completed tickets
SELECT
    sla_met,
    COUNT(*) AS ticket_count
FROM helpdesk_tickets
WHERE status IN ('Resolved', 'Closed')
GROUP BY sla_met;


-- Calculate overall SLA compliance percentage
SELECT
    COUNT(*) AS completed_tickets,
    
    COUNT(*) FILTER (WHERE sla_met = TRUE) AS sla_met_count,
    
    COUNT(*) FILTER (WHERE sla_met = FALSE) AS sla_breached_count,
    
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE sla_met = TRUE)
        / NULLIF(COUNT(*), 0),
        2
    ) AS sla_compliance_percentage

FROM helpdesk_tickets

WHERE status IN ('Resolved', 'Closed');



-- Compare SLA performance across priority levels
SELECT
    priority,
    COUNT(*) AS completed_tickets,
    
    COUNT(*) FILTER (WHERE sla_met = FALSE) AS breached_tickets,
    
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE sla_met = TRUE)
        / COUNT(*),
        2
    ) AS sla_compliance_percentage

FROM helpdesk_tickets

WHERE status IN ('Resolved', 'Closed')

GROUP BY priority

ORDER BY sla_compliance_percentage ASC;


-- Analyse ticket volume and average resolution time by category
SELECT
    category,
    COUNT(*) AS total_tickets,
    ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours
FROM helpdesk_tickets
GROUP BY category
ORDER BY total_tickets DESC;


-- Analyse SLA compliance by ticket category
SELECT
    category,
    COUNT(*) AS completed_tickets,

    COUNT(*) FILTER (
        WHERE sla_met = FALSE
    ) AS breached_tickets,

    ROUND(
        100.0 * COUNT(*) FILTER (WHERE sla_met = TRUE)
        / COUNT(*),
        2
    ) AS sla_compliance_percentage

FROM helpdesk_tickets

WHERE status IN ('Resolved', 'Closed')

GROUP BY category

ORDER BY sla_compliance_percentage ASC;


SELECT DISTINCT status
FROM helpdesk_tickets;

-- Analyse unresolved ticket backlog by priority
SELECT
    priority,
    COUNT(*) AS backlog_tickets
FROM helpdesk_tickets
WHERE status IN ('Open', 'In Progress')
GROUP BY priority
ORDER BY backlog_tickets DESC;


-- Calculate overall ticket backlog percentage
SELECT
    COUNT(*) AS total_tickets,
    COUNT(*) FILTER (
        WHERE status IN ('Open', 'In Progress')
    ) AS backlog_tickets,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE status IN ('Open', 'In Progress')
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS backlog_percentage
FROM helpdesk_tickets;

-- Inspect table structure and column data types
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'helpdesk_tickets'
    AND table_schema = 'public'
ORDER BY ordinal_position;


-- Analyse monthly incoming ticket volumes
SELECT
    DATE_TRUNC('month', created_at) AS ticket_month,
    COUNT(*) AS total_tickets
FROM helpdesk_tickets
GROUP BY ticket_month
ORDER BY ticket_month ASC;


-- Analyse performance across assigned support teams
SELECT
    assigned_team,
    COUNT(*) AS completed_tickets,
    ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours,
    COUNT(*) FILTER (
        WHERE sla_met = FALSE
    ) AS breached_tickets,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE sla_met = TRUE)
        / NULLIF(COUNT(*), 0),
        2
    ) AS sla_compliance_percentage
FROM helpdesk_tickets
WHERE status IN ('Resolved', 'Closed')
GROUP BY assigned_team
ORDER BY sla_compliance_percentage ASC;



-- Check missing values in completed tickets
SELECT
    COUNT(*) AS completed_tickets,

    COUNT(*) FILTER (
        WHERE sla_met IS NULL
    ) AS missing_sla,

    COUNT(*) FILTER (
        WHERE resolution_hours IS NULL
    ) AS missing_resolution_hours,

    COUNT(*) FILTER (
        WHERE resolved_at IS NULL
    ) AS missing_resolved_date

FROM helpdesk_tickets
WHERE status IN ('Resolved', 'Closed');



-- Analyse ticket demand by business department
SELECT
    department,
    COUNT(*) AS total_tickets,
    COUNT(*) FILTER (
        WHERE status IN ('Open', 'In Progress')
    ) AS backlog_tickets,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE status IN ('Open', 'In Progress')
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS backlog_percentage
FROM helpdesk_tickets
GROUP BY department
ORDER BY total_tickets DESC;



-- Analyse monthly ticket resolution performance
SELECT
    DATE_TRUNC('month', resolved_at) AS resolution_month,
    COUNT(*) AS completed_tickets,
    ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE sla_met = TRUE)
        / NULLIF(COUNT(*), 0),
        2
    ) AS sla_compliance_percentage
FROM helpdesk_tickets
WHERE status IN ('Resolved', 'Closed')
GROUP BY resolution_month
ORDER BY resolution_month ASC;



-- Final data integrity validation
SELECT
    COUNT(*) AS total_records,

    COUNT(DISTINCT ticket_id) AS unique_tickets,

    COUNT(*) FILTER (
        WHERE ticket_id IS NULL
    ) AS missing_ticket_ids,

    COUNT(*) FILTER (
        WHERE resolution_hours < 0
    ) AS negative_resolution_hours,

    COUNT(*) FILTER (
        WHERE resolved_at < created_at
    ) AS invalid_resolution_dates,

    COUNT(*) FILTER (
        WHERE sla_met <> (resolution_hours <= sla_target_hours)
        AND status IN ('Resolved', 'Closed')
    ) AS inconsistent_sla_records

FROM helpdesk_tickets;

