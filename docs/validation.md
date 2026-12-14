# Validation of the 10% follow-up results

## Checks
- Ran the R scripts 01 to 09 in sequence in a fresh RStudio session. No errors at all.
- Compared the 10%  rows (1,210 calls) in results/follow_up_comparison.csv to Table 3 in the report. All the values are identical.

## Patients with no recorded prior visits
- 473 of the 1,148 early returns (41.2%) were in this group.
- Random selection captured 49, logistic regression captured 1 and the prior inpatient rule captured 0.
- Both targeted rules almost entirely miss these patients so the overall precision and recall mask this gap.
