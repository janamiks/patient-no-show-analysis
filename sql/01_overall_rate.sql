-- Query 1: Overall no-show rate
-- Business question: What share of all appointments are missed?
-- Used as the baseline to compare every segment against.

SELECT COUNT(*) AS total_appointments,
       SUM(missed) AS missed,
       ROUND(100.0 * AVG(missed), 1) AS no_show_pct
FROM appointments;