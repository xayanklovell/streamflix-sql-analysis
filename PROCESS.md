# Project Process

## Approach

The project began with the supplied database setup and an inspection of the
three tables. The expected row counts were 12 users, 10 shows, and 25 viewing
records. The tables were linked through user and show IDs before moving into
the business questions.

The work progressed from selecting columns and filtering rows to aggregates,
grouped results, joins, and finally subqueries and conditional calculations.
Each question was kept under a numbered comment in `analysis.sql`, with a
semicolon ending each statement. Git commits preserved completed stages.

The analysis then fed into the findings report. An additional active-revenue
query was included so the revenue-by-plan comparison could be reproduced
directly, rather than inferred from the total subscriber counts.

## Challenges and solutions

### Understanding rows, columns, and query output

Early practice distinguished the table structure defined by `CREATE TABLE`
from the individual records added by `INSERT INTO`. Selecting `*` displayed
every column, while selecting `title` or `title, genre` displayed only those
fields. Adding a `WHERE` condition changed which records were included.

The setup statements create and fill tables but do not themselves display the
users as a results grid. A separate `SELECT` was used to inspect the records.

### Browser database resets

The browser later reported `no such table: users` even though the analysis
text was still visible. Only the demo table was loaded. Rerunning the complete
setup script restored the StreamFlix tables, after which the analysis ran
successfully. A fresh editor tab was also used to check typing and run the
three-table viewing query.

To protect the work, the master queries were saved in `analysis.sql` and
committed to GitHub rather than relying on browser text or temporary results.

### Completing the device-average query

The first Q8 attempt selected `device,` without a value after the comma and
tried to order by an average without grouping the records. The correction added
`AVG(minutes_watched) AS average_minutes` to the selected columns and
`GROUP BY device` before sorting by the average.

### Sorting and filtering groups

`DESC` was checked as highest to lowest, while `ASC` is lowest to highest.
For Q7, `HAVING COUNT(*) > 2` filtered the genre groups after counting. This
kept group filtering separate from `WHERE`, which filters individual rows.

## Analysis decisions

- Active subscription value includes only users with `is_active = 1`.
- Missing ages remain unknown. The unrated show is excluded from `AVG(rating)`
  and labelled explicitly in Q18 rather than assigned a zero rating.
- Viewing counts count recorded plays, not unique viewers. No active-user
  filter was added to the historical viewing questions.
- Users and shows are grouped by their IDs as well as names or titles where
  appropriate, so equal display names would not merge different entities.
- Q14 uses `LEFT JOIN` and a missing right-side `view_id` to retain users with
  no recorded activity. Their plan and active status make the result easier
  to interpret alongside the cancellation analysis.
- Q15 compares prices with the average across all users, independently of
  their viewing activity.
- Q16 divides cancelled users by all listed users in each plan. Decimal
  percentage arithmetic avoids integer division, and the result is rounded
  to one decimal place.
- Q17 groups by `LOWER(country)` without rewriting the supplied source values.
- Q18 checks for `NULL` before applying the rating categories.

## Validation

The saved queries were executed against a fresh database built from the
supplied setup script. The checks included these brief checkpoints:

| Check | Verified result |
|---|---|
| Q3 active monthly value | R1,242 |
| Q4 average rating | 7.8, with 1 missing rating excluded |
| Q5 users per plan | 4 each |
| Q11 most-played show | Township Tales, 5 plays |
| Q14 users without views | 3 |
| Q16 cancellation proportions | Basic 25%, Premium 0%, Standard 75% |
| Q17 normalized South Africa count | 5 |

The full analysis was also checked for question numbering, statement endings,
valid joins, and unchanged source row counts after execution. The findings
were checked against the query results.

## Interpretation

The main lesson from the investigation is that a correct calculation needs a
clear definition. Active subscription value is not the same as collected cash,
and a recorded cancellation proportion is not a monthly churn rate. Likewise,
the overlap between no viewing records and cancelled status suggests a useful
question to investigate, but does not prove why anyone cancelled.
