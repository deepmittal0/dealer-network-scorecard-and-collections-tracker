-- Measure dealer collections against due balances.
SELECT dealer,due-collected AS outstanding,ROUND(100.0*collected/NULLIF(due,0),1) AS collected_pct
FROM observations
ORDER BY outstanding DESC;
