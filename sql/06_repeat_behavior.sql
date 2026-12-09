-- Query 6: Repeat no-show behaviour
-- Business question: Are patients who missed their previous appointment more
-- likely to miss the next one? (Tests H4)
-- Skills: CTE, LAG() window function, PARTITION BY.
-- Note: first appointments (no previous visit) are excluded.

WITH ordered AS (
  SELECT patient_id, appointment_day, missed,
         LAG(missed) OVER (
           PARTITION BY patient_id
           ORDER BY appointment_day, scheduled_day
         ) AS prev_missed
  FROM appointments
)
SELECT prev_missed, COUNT(*) AS appts,
       ROUND(100.0 * AVG(missed), 1) AS no_show_pct
FROM ordered
WHERE prev_missed IS NOT NULL
GROUP BY prev_missed;