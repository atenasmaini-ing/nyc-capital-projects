# NYC Capital Projects: Budget and Schedule

A civil engineer's look at New York City's capital projects, using real public data, PostgreSQL and Power BI.

> **Status:** in progress. Data loaded and explored in PostgreSQL. Power BI dashboard coming next.

[![Rows per snapshot, with the latest one (May 2026) highlighted](https://raw.githubusercontent.com/atenasmaini-ing/nyc-capital-projects/main/images/data-notes-01-nyc.png)](https://github.com/atenasmaini-ing/nyc-capital-projects/blob/main/images/%20data-notes-01-nyc.png?raw=true)

## The data

- **Source:** NYC Open Data, [Capital Projects Dashboard - Citywide Budget and Schedule](https://data.cityofnewyork.us/d/fb86-vt7u)
- **Full table:** 56,525 rows, 8,171 distinct FMS IDs and 3,638 distinct PIDs.

## Real data is messy: what exploration showed

**1. The table is not one list of projects. It is 10 snapshots stacked together.**

Counting rows by `Reporting Period` showed 10 values, three per year, from May 2023 to May 2026:

`202305, 202309, 202401, 202405, 202409, 202501, 202505, 202509, 202601, 202605`

Analyzing the full table as-is would count the same project up to 10 times. For the current analysis I use only the latest snapshot, **202605 (May 2026)**.

**2. The latest snapshot: 5,801 rows, 5,608 FMS IDs and 3,063 PIDs.**

**3. 41% of budget lines have no project schedule.**

In the latest snapshot, 2,356 of 5,801 rows (41%) have no PID. These are budget lines without a construction schedule, so any schedule analysis has to treat them separately.

## SQL scripts

All exploration queries are in [`sql/01_exploration.sql`](sql/01_exploration.sql):

| # | Query | Result |
|---|-------|--------|
| 1 | Total rows, distinct FMS IDs and distinct PIDs in the full table | 56,525 / 8,171 / 3,638 |
| 2 | Rows per `Reporting Period` | 10 stacked snapshots |
| 3 | Same as query 1, latest snapshot only (202605) | 5,801 / 5,608 / 3,063 |
| 4 | Rows without PID in the latest snapshot | 2,356 (41%) |

**Tools:** PostgreSQL, DBeaver, Power BI (next step).

## Next steps

- Define the main question. Candidates:
  - Where does New York invest? Budget by agency, borough and category.
  - How long does each phase take, from design to construction?
- Clean money and date fields stored as text.
- Build a one- or two-page Power BI dashboard.

## Repository structure

```
nyc-capital-projects/
├── README.md
├── images/   charts
└── sql/      numbered SQL scripts, run in order
```

## About me

Civil engineer with 13+ years in infrastructure and water utilities, now working in data analysis (SQL, Power BI). I turn construction and infrastructure data into decisions.
