-- ============================================================
-- SupportPulse: advanced analysis (PostgreSQL)
-- Techniques: CTEs, window functions, conditional aggregation,
-- and a chi-square test
-- ============================================================


-- 1. Does the headline SLA rate hide overdue tickets?
-- The headline rate counts completed tickets only. Open tickets already past
-- their target have missed the SLA too, so this adds them to the denominator.
-- Snapshot: end of 2025. Statuses are as recorded in the dataset.
WITH ticket_state AS (
    SELECT
        sla_met,
        status IN ('Resolved', 'Closed') AS is_completed,
        status IN ('Open', 'In Progress')
            AND created_at + sla_target_hours * INTERVAL '1 hour'
                < TIMESTAMP '2026-01-01' AS is_overdue_open
    FROM helpdesk_tickets
)
SELECT
    COUNT(*) FILTER (WHERE is_completed) AS completed_tickets,
    COUNT(*) FILTER (WHERE is_overdue_open) AS overdue_open_tickets,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE sla_met)
        / COUNT(*) FILTER (WHERE is_completed), 2
    ) AS headline_sla_pct,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE sla_met)
        / COUNT(*) FILTER (WHERE is_completed OR is_overdue_open), 2
    ) AS sla_pct_including_overdue
FROM ticket_state;


-- 2. How badly are SLA targets missed?
-- Groups breaches by how far the resolution time went past the target.
WITH breaches AS (
    SELECT resolution_hours / sla_target_hours AS target_ratio
    FROM helpdesk_tickets
    WHERE sla_met = FALSE
),
banded AS (
    SELECT
        CASE
            WHEN target_ratio <= 1.25 THEN '1. Up to 25% over target'
            WHEN target_ratio <= 1.50 THEN '2. 25-50% over target'
            WHEN target_ratio <= 2.00 THEN '3. 50-100% over target'
            ELSE '4. More than double the target'
        END AS breach_severity
    FROM breaches
)
SELECT
    breach_severity,
    COUNT(*) AS breached_tickets,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_breaches
FROM banded
GROUP BY breach_severity
ORDER BY breach_severity;


-- 3. How does ticket demand change from month to month?
WITH monthly AS (
    SELECT
        DATE_TRUNC('month', created_at)::DATE AS ticket_month,
        COUNT(*) AS total_tickets
    FROM helpdesk_tickets
    GROUP BY 1
)
SELECT
    ticket_month,
    total_tickets,
    total_tickets - LAG(total_tickets) OVER (ORDER BY ticket_month)
        AS change_from_previous_month,
    ROUND(AVG(total_tickets) OVER (
        ORDER BY ticket_month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 1) AS three_month_average
FROM monthly
ORDER BY ticket_month;


-- 4. How do teams rank against the overall SLA rate?
WITH team_sla AS (
    SELECT
        assigned_team,
        COUNT(*) AS completed_tickets,
        COUNT(*) FILTER (WHERE sla_met) AS met
    FROM helpdesk_tickets
    WHERE status IN ('Resolved', 'Closed')
    GROUP BY assigned_team
)
SELECT
    RANK() OVER (ORDER BY 1.0 * met / completed_tickets DESC) AS team_rank,
    assigned_team,
    completed_tickets,
    ROUND(100.0 * met / completed_tickets, 2) AS sla_pct,
    ROUND(
        100.0 * met / completed_tickets
        - 100.0 * SUM(met) OVER () / SUM(completed_tickets) OVER (), 2
    ) AS points_vs_overall
FROM team_sla
ORDER BY team_rank;


-- 5. Are the differences between teams statistically meaningful?
-- Chi-square test of independence: 5 teams x met/breached = 4 degrees of freedom.
-- The 5% critical value is 9.488. A smaller result means that the gaps between
-- teams could easily be chance.
WITH observed AS (
    SELECT assigned_team, sla_met, COUNT(*)::NUMERIC AS observed_count
    FROM helpdesk_tickets
    WHERE status IN ('Resolved', 'Closed')
    GROUP BY assigned_team, sla_met
),
expected AS (
    SELECT
        observed_count,
        SUM(observed_count) OVER (PARTITION BY assigned_team)
            * SUM(observed_count) OVER (PARTITION BY sla_met)
            / SUM(observed_count) OVER () AS expected_count
    FROM observed
)
SELECT
    ROUND(SUM(POWER(observed_count - expected_count, 2) / expected_count), 3)
        AS chi_square,
    9.488 AS critical_value_5pct,
    SUM(POWER(observed_count - expected_count, 2) / expected_count) > 9.488
        AS is_significant
FROM expected;
