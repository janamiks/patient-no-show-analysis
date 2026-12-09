-- Query 4: No-show rate by segment (age group, weekday, wait bucket)
-- Business question: Which patient and appointment segments miss the most appointments?
-- Tests H1 (wait time) and H3 (age).

-- 4a: By age group
SELECT age_group,
       COUNT(*) AS appts,
       ROUND(100.0 * AVG(missed), 1) AS no_show_pct
FROM appointments
GROUP BY age_group
ORDER BY no_show_pct DESC;

-- 4b: By appointment weekday
SELECT weekday,
       COUNT(*) AS appts,
       ROUND(100.0 * AVG(missed), 1) AS no_show_pct
FROM appointments
GROUP BY weekday
ORDER BY no_show_pct DESC;

-- 4c: By wait bucket
SELECT wait_bucket,
       COUNT(*) AS appts,
       ROUND(100.0 * AVG(missed), 1) AS no_show_pct
FROM appointments
GROUP BY wait_bucket
ORDER BY no_show_pct DESC;