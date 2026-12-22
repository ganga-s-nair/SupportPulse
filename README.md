
# SupportPulse | IT Service Desk Analytics

An end-to-end data analytics project designed to evaluate IT service desk performance, identify operational bottlenecks and support data-driven decision-making.

## Dashboard Preview

![SupportPulse Dashboard](Screenshots/supportpulse_dashboard.png)

## Business Objectives

- Monitor IT support ticket volumes and demand trends.
- Evaluate Service Level Agreement (SLA) compliance.
- Identify unresolved tickets and backlog distribution.
- Compare performance across IT support teams.
- Analyse ticket resolution efficiency.
- Identify departments with higher operational support demand.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Synthetic dataset generation |
| Pandas | Data manipulation |
| Faker | Synthetic data creation |
| PostgreSQL | Database management |
| SQL | Data exploration, validation and analysis |
| Power BI | Interactive dashboard development |
| DAX | KPI calculations and measures |
| GitHub | Version control and project documentation |

## Dataset Overview

The project uses a synthetic dataset containing 3,000 IT helpdesk tickets created during 2025.

- 14 data attributes
- 8 business departments
- 5 IT support teams
- 5 ticket categories
- 4 priority levels
- 4 ticket statuses

The dataset includes ticket creation and resolution timestamps, assigned teams, issue descriptions, resolution summaries, SLA targets and compliance indicators.

No real customer or organisational data was used.

## Project Workflow

1. Generate synthetic helpdesk data using Python.
2. Import the dataset into PostgreSQL.
3. Perform exploratory data analysis using SQL.
4. Validate data quality and integrity.
5. Connect PostgreSQL to Power BI.
6. Develop calculated measures using DAX.
7. Build an interactive performance dashboard.
8. Validate dashboard results against SQL outputs.

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Tickets | 3,000 |
| Completed Tickets | 2,432 |
| Unresolved Tickets | 568 |
| Backlog Rate | 18.93% |
| SLA Compliance Rate | 65.13% |
| Average Resolution Time | 9.95 hours |
| SLA Breaches | 848 |

## Key Business Insights

### SLA Performance

Only 65.13% of completed tickets met their SLA targets, with 848 completed tickets breaching their assigned targets.

### Ticket Backlog

568 tickets remain unresolved, representing 18.93% of total ticket volume.

Medium-priority tickets account for the largest backlog, with 272 unresolved tickets.

### Support Team Performance

Application Support achieved the highest SLA compliance rate at 69.05%, while Desktop Support recorded the lowest at 61.82%.

### Department Performance

Customer Service generated the highest ticket volume, with 399 tickets and 85 unresolved cases.

Its backlog rate of 21.30% was the highest among the eight departments.

### Monthly Performance

December recorded the highest incoming ticket volume, with 267 tickets.

July recorded the lowest monthly SLA compliance rate among resolution months in 2025, at 57.28%.

## Business Recommendations

- Investigate the underlying causes of SLA breaches.
- Prioritise unresolved critical and high-priority tickets.
- Review Desktop Support workload and resolution processes.
- Investigate recurring issues within Customer Service.
- Establish regular monitoring of backlog and SLA performance.

## Data Quality Validation

SQL validation was performed to identify:

- Duplicate ticket identifiers
- Missing ticket identifiers
- Missing resolution timestamps
- Missing SLA indicators
- Negative resolution durations
- Invalid resolution dates
- Inconsistent SLA calculations

Dashboard metrics were cross-validated against SQL analysis results.

## Repository Structure

```text
SupportPulse/
├── data/
│   └── helpdesk_tickets.csv
├── python/
│   └── generate_dataset.ipynb
├── sql/
│   └── helpdesk_analysis.sql
├── PowerBI/
│   └── SupportPulse_Dashboard.pbix
├── Screenshots/
│   └── supportpulse_dashboard.png
└── README.md
```

## How to Explore This Project

1. Download the repository.
2. Explore the synthetic dataset in the data folder.
3. Import the dataset into a PostgreSQL table named helpdesk_tickets using appropriate column data types.
4. Execute the SQL analysis queries.
5. Open the Power BI dashboard using Power BI Desktop.

## Project Limitations

- The dataset is synthetic and does not represent actual organisational performance.
- Departments and support teams were assigned at random, so differences between them reflect chance and demonstrate the analysis method rather than real performance gaps.
- The analysis focuses on tickets created during 2025, including tickets resolved after the end of 2025.
- The original CSV is the authoritative dataset for the reported findings. Regenerating the dataset may produce different results.
- Refreshing the Power BI dashboard requires configuring a local PostgreSQL connection.

## Author

**Ganga Santhosh Nair**

Master of Data Science | Deakin University

Skills: Python, SQL, PostgreSQL, Power BI, DAX, Data Analysis and Business Intelligence.
