-- Query 7: Monthly no-shows and running total
-- Business question: How do missed appointments accumulate over time,
-- and is the monthly no-show rate stable?
-- Skills: CTE, SUM() OVER (window function), running total.
-- Note: the first and last months may be partial, so compare rates, not counts.

WITH monthly AS (
  SELECT appointment_month,
         COUNT(*) AS appts,
         SUM(missed) AS missed
  FROM appointments
  GROUP BY appointment_month
)
SELECT appointment_month, appts, missed,
       ROUND(100.0 * missed / appts, 1) AS no_show_pct,
       SUM(missed) OVER (ORDER BY appointment_month) AS running_total
FROM monthly
ORDER BY appointment_month;