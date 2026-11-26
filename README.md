# StreamFlix SQL Analysis

StreamFlix is the streaming service used in this SQL analytics project. The
analysis investigates subscription value, cancellations, viewing engagement, and
data quality using a supplied training dataset. It includes all 18 required
queries and one additional revenue-by-plan query, with a business report that
connects the results to a focused retention recommendation.

- **Name:** Xayan Kyle Lovell
- **Cohort:** September 2025 cohort
- **Course:** Melsoft Academy - SQL for Data Analysis, Project 1 of 3

## Dataset

| Table | Rows | Contents |
|---|---:|---|
| `users` | 12 | Subscriber details, plan, monthly price, active status, and cancellation date |
| `shows` | 10 | Show titles, genres, ratings, release years, and durations |
| `views` | 25 | Viewing records linking users and shows, with dates, minutes, and devices |

`views.user_id` links to `users.user_id`, and `views.show_id` links to
`shows.show_id`. The supplied data includes three missing ages, one missing show
rating, and inconsistent capitalization in country names. These values are
handled in the queries; the supplied setup data is preserved.

## Run the analysis

### SQLiteOnline

1. Open [SQLiteOnline](https://sqliteonline.com/) and connect to SQLite.
2. Run the entire [`streamflix_setup.sql`](streamflix_setup.sql) file first.
3. Run [`analysis.sql`](analysis.sql) in the same database. It contains Q1-Q18,
   followed by Extra 1.
4. Use the numbered result buttons to view each query's output.

The setup should create 12 users, 10 shows, and 25 viewing records. A browser's
memory database may reset after a reload; run the setup again if the tables
disappear. Keep the master copy of each query in the saved SQL file.

### SQLite command line

With Git and the SQLite command-line tool installed:

```bash
git clone https://github.com/xayanklovell/streamflix-sql-analysis.git
cd streamflix-sql-analysis
sqlite3 streamflix.db < streamflix_setup.sql
sqlite3 -header -column streamflix.db < analysis.sql
```

Running the setup again replaces the three sample tables. The analysis queries
read the data without changing it. No Python packages or other application
dependencies are required to run the SQL.

## Three key findings

1. **Premium contributes the most active monthly subscription value:** R796 of
   R1,242, approximately 64.1% of the total.
2. **Standard has the highest recorded cancellation proportion:** 3 of its 4
   users are cancelled, compared with 1 of 4 Basic users and 0 of 4 Premium users.
3. **Drama leads recorded viewing:** 654 of 1,139 minutes, approximately 57.4%.
   Township Tales is the most-played show, with 5 plays.

Read [`FINDINGS.md`](FINDINGS.md) for the supporting results, recommendation,
and limitations. These figures describe the supplied snapshot: active
subscription value is an estimate, and cancellation proportions are not monthly
churn rates.

## SQL skills demonstrated

- Filtering and selecting data with `SELECT` and `WHERE`.
- Aggregation with `SUM`, `AVG`, `COUNT`, `GROUP BY`, and `HAVING`.
- Combining related tables with `JOIN` and finding missing matches with
  `LEFT JOIN`.
- Ranking results with `ORDER BY` and `LIMIT`.
- Comparing values with a subquery.
- Conditional calculations and labels with `CASE`.
- Handling `NULL` values and normalizing text with `LOWER`.
- Translating query results into business findings with explicit limitations.

## Files

| File | Purpose |
|---|---|
| [`streamflix_setup.sql`](streamflix_setup.sql) | Supplied database creation and sample data |
| [`analysis.sql`](analysis.sql) | Numbered analysis queries and the extra revenue query |
| [`FINDINGS.md`](FINDINGS.md) | Business findings and recommendation |
| [`PROCESS.md`](PROCESS.md) | Approach, challenges, fixes, and validation |
| [`sql-project1-streamflix.pdf`](sql-project1-streamflix.pdf) | Original assignment brief |
