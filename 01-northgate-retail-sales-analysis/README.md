# Northgate Retail Sales & Reconciliation Analysis

**Question:** Where is revenue and margin coming from, where are returns concentrated, and do sales-system totals agree with the finance ledger?

**Tools:** Excel (dashboard with live formulas, pivot-style KPI tables), Python/pandas for cleaning and validation.

**Data:** Northgate Retail is a fictional company created for this case study. Synthetic 2025 retail dataset generated for this portfolio (6,500 orders, 6 UK stores). It is not employer or client data. A raw file with inconsistent category casing is kept alongside the clean file to show the cleaning step.

## Headline results
- Revenue was £846,216 across 6,500 orders; gross margin 40.2%, average order value £130.
- Furniture was the largest category at £355,171; margin and discount should be reviewed together before chasing volume.
- Furniture had the highest return rate (8.7%), so product-page sizing/quality checks are the first recommendation.
- Reconciliation flagged 7 of 72 month-store records above the 1% / £500 threshold, totalling £2,305 absolute variance to investigate — not written off.

## Method
1. Standardised category labels and validated dates, units, prices and discounts.
2. Built monthly, category and store KPI tables: revenue, gross profit/margin, average order value, discount and return rate.
3. Reconciled sales-system revenue to a finance ledger at month-store level.
4. Flagged variances above **1% or £500** as “Investigate” instead of silently adjusting them.

## Files
- `retail_kpi_reconciliation.xlsx` — dashboard, KPI tables, reconciliation and clean data
- `data/retail_sales_raw.csv`, `data/retail_sales_clean.csv`, `data/finance_reconciliation.csv`
- `charts/` — monthly revenue, category revenue/margin, reconciliation variance

## Recommendations
- Investigate flagged month-store variances with Finance before month-end close; check returns timing and discount posting first.
- Review Furniture returns (product information, delivery damage, sizing) before increasing promotion.
- Protect margin in high-discount categories with discount approval thresholds and margin floors.
