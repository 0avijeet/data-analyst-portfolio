# Power BI / Tableau measure definitions

These are the exact definitions used in the Excel dashboard, written so the same model can be rebuilt in Power BI (DAX) or Tableau.

```DAX
Good Units = SUM ( Production[good_units] )
Defect Rate = DIVIDE ( SUM ( Production[defect_units] ), SUM ( Production[produced_units] ) )
OEE Proxy = AVERAGE ( Production[oee_proxy] )
Cost Variance % =
DIVIDE ( SUM ( Production[actual_cost_gbp] ) - SUM ( Production[budget_cost_gbp] ),
         SUM ( Production[budget_cost_gbp] ) )
Downtime Hours = SUM ( Production[downtime_hours] )
```

Tableau equivalents use the same numerators/denominators as calculated fields; OEE is averaged at week-line grain and must not be summed.
