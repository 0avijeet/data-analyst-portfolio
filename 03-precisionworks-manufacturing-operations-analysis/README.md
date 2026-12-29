# PrecisionWorks Manufacturing Operations Analysis

**Question:** Which production line is losing the most output, is the loss availability, performance or quality, and what is it doing to cost?

**Tools:** Excel dashboard with live formulas, KPI definitions written as Power BI DAX / Tableau calculated fields, Python for data preparation and charts.

**Data:** PrecisionWorks is a fictional company created for this case study. Synthetic weekly production data for 4 lines over 52 weeks. It is not employer or client data, and OEE is labelled a proxy because the three components are modelled inputs.

## Headline results
- Average OEE proxy was 82.3%; Line A led at 85.9% while Line D lagged at 76.6%.
- Total downtime was 708 hours; Unplanned maintenance was the largest recorded reason at 27.0% of downtime.
- Actual cost ran 2.3% above budget, so OEE gains need to be tracked alongside cost variance, not in isolation.
- The dashboard separates availability, performance and quality so managers can see which loss to fix first.

## Method
1. Defined availability, performance and quality separately, then combined them into an OEE proxy.
2. Compared lines on good units, defect rate, downtime and cost variance.
3. Built a downtime Pareto so improvement work starts with the largest loss category.
4. Wrote every KPI definition down (`power_bi_dax_measures.md`) so Excel, Power BI and Tableau versions agree.

## Files
- `manufacturing_operations_dashboard.xlsx` — dashboard, line/monthly KPIs, Pareto, weekly data
- `data/production_weekly.csv`, `data/downtime_by_reason.csv`
- `charts/` — OEE by line, downtime Pareto

## Recommendations
- Start improvement work on the lowest-OEE line and the top downtime reason; re-measure after 4 weeks.
- Report cost variance next to OEE in the weekly meeting to avoid output gains that cost more than they save.
- Add reason-code discipline at shift handover so the Pareto stays trustworthy.
