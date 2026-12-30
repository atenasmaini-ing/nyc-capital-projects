# NYC Capital Projects: Budget and Schedule

A civil engineer's look at New York City's capital projects, using real public data, PostgreSQL and Power BI.

![NYC Capital Projects dashboard, May 2026 report](images/dashboard.jpg)

## Key insights (May 2026 report)

- **3,063 projects** and **$160.3B** in committed budget.
- **DDC, DEP and DOT manage 74%** of the budget.
- **Citywide projects**, not tied to a single borough, hold the largest share: **$43.5B**.
- **Construction** is the most common phase, with **665 projects**.

## The data

- **Source:** NYC Open Data, [Capital Projects Dashboard - Citywide Budget and Schedule](https://data.cityofnewyork.us/d/fb86-vt7u)
- **Full table:** 56,525 rows, 8,171 distinct FMS IDs and 3,638 distinct PIDs.
- An **FMS ID** is a budget line in the City's financial system. A **PID** is a project. One budget line can fund more than one project.

## Real data is messy: what I found and how I handled it

**1. The table is 10 snapshots stacked together.**
Counting rows by `Reporting Period` showed 10 reports, from May 2023 to May 2026. Summing the full table would count the same project up to 10 times, so the analysis uses only the latest snapshot, **May 2026**: 5,801 rows, 5,608 FMS IDs and 3,063 PIDs.

**2. Money and dates were stored as text.**
I converted `Total Budget` and `Spend to Date` to numbers and `Forecast Completion` to a date, in a clean view called `projects_latest`.

**3. Some budget lines repeat across projects.**
Total Budget belongs to the budget line, not to the project. When a budget line funds several projects, its amount repeats on each row and would be summed more than once. The view `budget_by_fms` keeps one row per budget line and agency: 5,647 rows (5,608 budget lines, plus 39 shared by two agencies). Its total matches in PostgreSQL and Power BI.

**4. Borough is safe to sum, phase is not.**
Every budget line belongs to a single borough, so budget by borough has no double counting. But 96 budget lines span more than one phase, so the phase chart shows the number of projects instead of budget.

**5. 41% of rows have no project schedule.**
In the latest snapshot, 2,356 of 5,801 rows have no PID, so any schedule analysis has to treat them separately.

## SQL scripts

Run in order, in PostgreSQL:

| Script | What it does |
|--------|--------------|
| [`01_exploration.sql`](sql/01_exploration.sql) | Row counts, the 10 stacked snapshots and missing PIDs |
| [`02_cleaning.sql`](sql/02_cleaning.sql) | Converts money and dates, and creates the `projects_latest` view |
| [`03_budget_by_fms.sql`](sql/03_budget_by_fms.sql) | Finds repeated budget lines, creates the `budget_by_fms` view and checks borough and phase |

## Power BI dashboard

- Connected to PostgreSQL in Import mode, using the two views.
- Main measures: `Total Budget` (sum of the deduplicated view), `Projects` (distinct PIDs), `Top 3 Agencies Share` and `Citywide Budget`.
- Every total was checked against the same query in SQL.

**Tools:** PostgreSQL, DBeaver, Power BI.

## Next steps

- Add filters by borough and agency, with a star schema that links both views.
- Analyze schedules: how long each phase takes, from design to construction.

## Repository structure

```
nyc-capital-projects/
├── README.md
├── images/   dashboard and charts
└── sql/      numbered SQL scripts, run in order
```

## About me

Civil engineer with 13+ years in infrastructure and water utilities, now working in data analysis (SQL, Power BI). I turn construction and infrastructure data into decisions.

