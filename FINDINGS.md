# StreamFlix: Business Findings

Standard shows the clearest retention concern in this dataset: three of its four subscribers are marked cancelled. Premium combines the most viewing activity with no recorded cancellations. These patterns support investigating engagement among Standard subscribers, while the small sample prevents firm conclusions about what causes cancellation.

## Subscription value and cancellations

Q3 returns **R1,242 in active monthly subscription value** across eight active users. Extra 1 breaks that total down by plan:

| Plan | Active monthly value |
|---|---:|
| Premium | R796 |
| Basic | R297 |
| Standard | R149 |
| **Total** | **R1,242** |

Premium contributes approximately **64.1%** of this value, making it the strongest plan by current active subscription value. These amounts use the brief's Rand convention and sum the stored monthly prices of users marked active. They estimate value at the recorded status snapshot; they are not evidence of collected cash, payment success, or revenue as of November.

Each plan contains four users (Q5). Q16 identifies the following recorded cancellation proportions:

| Plan | Cancelled users | Proportion of listed users |
|---|---:|---:|
| Standard | 3 of 4 | 75% |
| Basic | 1 of 4 | 25% |
| Premium | 0 of 4 | 0% |

Standard accounts for three of the four cancellations overall. These proportions describe the supplied users; they are not monthly churn rates calculated from subscribers at risk during a defined period.

## Engagement and content

Premium users generated **14 viewing records**, compared with **6 for Basic** and **5 for Standard** (Q12). Equal plan headcounts make Premium's higher activity noteworthy, although subscription length and viewing opportunities may differ.

Across 25 viewing records (Q9), the genre totals sum to **1,139 minutes** (Q10). Drama leads with **654 minutes**, approximately **57.4%** of all recorded viewing. Thriller follows with 243 minutes, Documentary with 154, and Comedy with 88. Township Tales has the most plays: five (Q11). Minutes and plays measure different aspects of engagement.

The three users with the highest total viewing time are Thabo Nkosi (**200 minutes**), Naledi Khumalo (**195**), and Zinhle Ndlovu (**190**) (Q13). All three are Premium subscribers (Q1).

Q14 identifies three users with no viewing records: Kagiso Molefe, Tshepo Maseko, and Lebo Sithole. All three are marked cancelled in the users table, accounting for **75% of cancelled users**. This is an association: the extract cannot establish whether low engagement preceded cancellation or caused it.

## Data quality and limitations

Three users have missing ages, representing **25%** of users (Q2). Market Day has no rating; Q4's average of **7.8** uses the nine known ratings, while Q18 distinguishes unrated shows. Missing values are not zeros.

Country capitalization splits South Africa into two raw groups. Normalizing with `LOWER()` gives **South Africa: 5 users, Nigeria: 4, Kenya: 3** (Q17). Uncorrected labels would split regional totals and could distort country comparisons or campaign targeting. The data team should introduce canonical country labels or codes, validate them when records enter the system, and retain the original values for audit purposes.

The dataset has only **12 users and four per plan**. Viewing dates span **15 March to 10 June 2026**, while cancellation dates extend to **15 June**. No viewing records means no activity in this extract, not necessarily lifetime inactivity. Stored plan labels lack change history, so they cannot establish each user's plan on every viewing date.

## Primary recommendation

**Investigate and test early engagement support for Standard subscribers.** Standard's three cancellations and the overlap between missing viewing activity and cancelled status justify a focused retention experiment, rather than assuming a plan upgrade would solve the problem.

In a larger prospective sample, randomly offer new Standard subscribers a guided first-watch experience and compare them with a control group. Drama, including Township Tales, is a candidate to promote within that experience because it leads recorded engagement. Measure **first-week viewing activation** and **30-day cancellation**, using consistent observation periods. This tests whether the intervention improves engagement and retention before broader investment.
