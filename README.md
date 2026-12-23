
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

### The headline SLA rate hides overdue tickets

65.13% of completed tickets met their SLA target. That rate leaves out open tickets, and 565 of the 568 unresolved tickets were already past their target at the end of 2025. Counting those as missed lowers SLA compliance to **52.85%**.

### Most breaches are narrow misses

Of the 848 breached tickets, 498 (59%) were resolved within 1.5 times their target. Another 138 (16%) took more than double the target.

### Team differences are not statistically significant

Application Support had the highest SLA compliance (69.05%) and Desktop Support the lowest (61.82%). A chi-square test gave 7.17 against a 5% critical value of 9.49 (4 degrees of freedom, p = 0.13), so a gap this size could easily be chance. Ranking teams on these figures would be misleading.

### Backlog and demand

- Medium-priority tickets make up the largest share of the backlog, with 272 of 568 unresolved tickets.
- Customer Service raised the most tickets (399) and had the highest backlog rate (21.30%).
- Monthly demand was steady, ranging from 232 tickets in September to 267 in December.

## Business Recommendations

If this were a real service desk, the analysis would support these actions:

1. **Report SLA compliance with overdue open tickets included**, alongside the completed-ticket rate, so that a growing backlog cannot hide behind a healthy headline figure.
2. **Alert teams before a ticket reaches its target**, because most breaches are narrow misses that earlier action could prevent.
3. **Review tickets that take more than double their target separately**, because they are likely to have different causes from narrow misses.
4. **Avoid judging teams on small SLA gaps** until the differences are statistically meaningful.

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
│   ├── create_table.sql
│   ├── helpdesk_analysis.sql
│   └── advanced_analysis.sql
├── PowerBI/
│   └── SupportPulse_Dashboard.pbix
├── Screenshots/
│   └── supportpulse_dashboard.png
└── README.md
```

## How to Explore This Project

1. Download the repository.
2. Explore the synthetic dataset in the data folder.
3. Run `sql/create_table.sql`, then import `data/helpdesk_tickets.csv` into the `helpdesk_tickets` table.
4. Run `sql/helpdesk_analysis.sql` for the core KPIs, then `sql/advanced_analysis.sql` for the deeper analysis.
5. Open the Power BI dashboard using Power BI Desktop.

## Project Limitations

- The dataset is synthetic and does not represent actual organisational performance.
- Departments and support teams were assigned at random, so differences between them reflect chance and demonstrate the analysis method rather than real performance gaps.
- Ticket statuses were also assigned at random, so older tickets are as likely to be open as recent ones. This makes the overdue backlog larger than a real service desk would normally show.
- The analysis focuses on tickets created during 2025, including tickets resolved after the end of 2025.
- The original CSV is the authoritative dataset for the reported findings. Regenerating the dataset may produce different results.
- Refreshing the Power BI dashboard requires configuring a local PostgreSQL connection.

## Author

**Ganga Santhosh Nair**

Master of Data Science | Deakin University

Skills: Python, SQL, PostgreSQL, Power BI, DAX, Data Analysis and Business Intelligence.
