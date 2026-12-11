USE uav_fleet_db;

-- Overall statistics
SELECT *
FROM v_benchmark_statistics;

-- Hourly statistics
SELECT *
FROM v_hourly_statistics
ORDER BY sample_date, sample_hour;

-- Value distribution
SELECT
    CASE
        WHEN sample_value < 25 THEN '0-25'
        WHEN sample_value < 50 THEN '25-50'
        WHEN sample_value < 75 THEN '50-75'
        ELSE '75-100'
    END AS value_range,
    COUNT(*) AS total_samples
FROM benchmark_samples
GROUP BY value_range
ORDER BY value_range;

-- Samples above the overall average
WITH average_value AS (
    SELECT AVG(sample_value) AS avg_value
    FROM benchmark_samples
)
SELECT COUNT(*) AS above_average
FROM benchmark_samples
CROSS JOIN average_value
WHERE sample_value > average_value.avg_value;

-- Audit summary
SELECT *
FROM v_audit_summary;