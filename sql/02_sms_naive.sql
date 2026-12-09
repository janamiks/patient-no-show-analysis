-- Query 2: SMS vs. no SMS (naive comparison)
-- Business question: Do patients who receive an SMS reminder miss fewer appointments?
-- Caution: this ignores waiting time, so the result is likely confounded.
-- See 03_sms_by_wait.sql for the controlled comparison.

SELECT sms_received, COUNT(*) AS appts,
       ROUND(100.0 * AVG(missed), 1) AS no_show_pct
FROM appointments
GROUP BY sms_received;