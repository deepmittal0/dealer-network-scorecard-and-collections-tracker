SELECT
    sum(outstanding) AS "Open balance",
    MIN(score) AS "Lowest score",
    sum(oldest_bucket='61+') AS "Dealers over 60 days"
FROM result;
