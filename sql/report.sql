SELECT dealer,due-collected AS outstanding,round(30.0*(due-collected)/nullif(credit_sales,0),2) AS dso_days,CASE WHEN oldest_days<=30 THEN '0-30' WHEN oldest_days<=60 THEN '31-60' ELSE '61+' END AS oldest_bucket,round(70.0*collected/nullif(due,0)+30.0*max(0,1-oldest_days/90.0),1) AS score
FROM observations
ORDER BY score;
