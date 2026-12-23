-- ============================================================
-- SupportPulse: table definition and data load
-- Run this first, then helpdesk_analysis.sql and advanced_analysis.sql
-- ============================================================

CREATE TABLE IF NOT EXISTS helpdesk_tickets (
    ticket_id           VARCHAR(20) PRIMARY KEY,
    created_at          TIMESTAMP NOT NULL,
    resolved_at         TIMESTAMP,
    department          VARCHAR(50),
    category            VARCHAR(50),
    subcategory         VARCHAR(100),
    priority            VARCHAR(20),
    status              VARCHAR(20),
    assigned_team       VARCHAR(50),
    resolution_hours    NUMERIC(8, 2),
    sla_target_hours    NUMERIC(8, 2),
    sla_met             BOOLEAN,
    issue_description   TEXT,
    resolution_summary  TEXT
);

-- Load data/helpdesk_tickets.csv with pgAdmin:
-- right-click the table > Import/Export Data > Import, Format: csv, Header: on
-- Or from psql, in the repository folder:
-- \copy helpdesk_tickets FROM 'data/helpdesk_tickets.csv' WITH (FORMAT csv, HEADER true)
