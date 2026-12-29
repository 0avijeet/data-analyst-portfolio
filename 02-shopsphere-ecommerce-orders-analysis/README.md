# ShopSphere E-commerce Orders Analysis

**Question:** Which customers and channels drive revenue, how repeatable is that revenue, and which previously active customers have gone quiet?

**Tools:** SQL (SQLite), joins, CTEs, aggregation, date logic; Python only to load the database and chart query outputs.

**Data:** ShopSphere is a fictional company created for this case study. Synthetic customers/products/orders/order-items tables (800 customers, 3,500 orders, 8,791 order lines). Not employer or client data.

## Headline results
- Completed orders generated £3,531,349 over 24 months from 557 active customers.
- 64.6% of active customers ordered more than once — retention is a bigger lever than pure acquisition.
- Corporate was the largest segment at £1,884,220; compare revenue per customer, not just total revenue, before shifting sales effort.
- Every join is row-count checked first, so revenue cannot silently inflate through duplicated order lines.

## Method
1. Loaded four normalised tables into `customer_orders.db`.
2. Ran row-count checks after joins before trusting any revenue total.
3. Filtered to completed orders for revenue KPIs; returns/cancellations stay visible in the source data.
4. Segmented revenue, repeat behaviour, channel average order value, product/category margin and at-risk customers.

## Files
- `queries.sql` — 8 commented queries
- `customer_orders.db` — ready-to-query SQLite database
- `data/` — source tables plus one CSV result per query
- `charts/` — monthly and segment revenue

## Recommendations
- Build a reactivation list from the at-risk query, prioritising customers with the most past completed orders.
- Protect repeat behaviour with account reviews for Small Business/Corporate customers rather than blanket discounting.
- Keep the row-count check as a standard first query in any new reporting dataset.
