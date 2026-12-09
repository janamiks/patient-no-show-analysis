-- Query 5: Highest no-show neighbourhoods
-- Business question: Which neighbourhoods have the highest no-show rates?
-- Neighbourhoods with fewer than 500 appointments are excluded because
-- their rates are too unstable to compare.
-- Skills: CTE, HAVING, RANK() window function.

WITH hood AS (
  SELECT neighbourhood, COUNT(*) AS appts,
         ROUND(100.0 * AVG(missed), 1) AS no_show_pct
  FROM appointments
  GROUP BY neighbourhood
  HAVING COUNT(*) >= 500
)
SELECT *, RANK() OVER (ORDER BY no_show_pct DESC) AS risk_rank
FROM hood
ORDER BY risk_rank
LIMIT 10;