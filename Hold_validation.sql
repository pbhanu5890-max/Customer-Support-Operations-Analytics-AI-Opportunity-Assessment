SELECT
    issue_subcategory,
    ROUND(AVG(hold_time_min)::numeric, 2) AS avg_hold_time
FROM raw_interactions
GROUP BY 1
ORDER BY avg_hold_time DESC;