-- Query 3: SMS vs. no SMS within each wait bucket
-- Business question: Do SMS reminders reduce no-shows once waiting time is held roughly constant?
-- Why: Query 2 ignored waiting time, which is a confounder. Compare SMS vs. no SMS
-- only within the same bucket.
-- Note: same-day appointments may have no SMS group, so compare only where both exist.

SELECT wait_bucket, sms_received, COUNT(*) AS appts,
       ROUND(100.0 * AVG(missed), 1) AS no_show_pct
FROM appointments
GROUP BY wait_bucket, sms_received
ORDER BY
  CASE wait_bucket
    WHEN 'Same day'  THEN 1
    WHEN '1-7 days'  THEN 2
    WHEN '8-30 days' THEN 3
    ELSE 4
  END,
  sms_received;