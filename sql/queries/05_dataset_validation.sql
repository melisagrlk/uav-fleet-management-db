-- Project: UAV Fleet Management Database
-- Purpose: Validate synthetic dataset integrity

USE uav_fleet_db;

-- 1. Record counts
SELECT 'station' AS table_name, COUNT(*) AS total_records
FROM station
UNION ALL
SELECT 'operator', COUNT(*) FROM operator
UNION ALL
SELECT 'system_config', COUNT(*) FROM system_config
UNION ALL
SELECT 'benchmark_samples', COUNT(*) FROM benchmark_samples;

-- 2. Total synthetic records
SELECT
    (SELECT COUNT(*) FROM station) +
    (SELECT COUNT(*) FROM operator) +
    (SELECT COUNT(*) FROM system_config) +
    (SELECT COUNT(*) FROM benchmark_samples)
    AS total_records;

-- 3. NULL value validation
SELECT COUNT(*) AS null_records
FROM benchmark_samples
WHERE sample_time IS NULL
   OR sample_value IS NULL;

-- 4. Value range validation
SELECT COUNT(*) AS invalid_values
FROM benchmark_samples
WHERE sample_value NOT BETWEEN 0 AND 100;

-- 5. Duplicate timestamp validation
SELECT
    sample_time,
    COUNT(*) AS duplicate_count
FROM benchmark_samples
GROUP BY sample_time
HAVING COUNT(*) > 1;

-- 6. Descriptive statistics
SELECT
    COUNT(*) AS total_samples,
    MIN(sample_value) AS minimum_value,
    MAX(sample_value) AS maximum_value,
    ROUND(AVG(sample_value), 2) AS average_value,
    ROUND(STDDEV_POP(sample_value), 2) AS standard_deviation
FROM benchmark_samples;

-- 7. Timestamp range
SELECT
    MIN(sample_time) AS first_sample,
    MAX(sample_time) AS last_sample,
    TIMESTAMPDIFF(
        SECOND,
        MIN(sample_time),
        MAX(sample_time)
    ) AS duration_seconds
FROM benchmark_samples;

-- 8. Primary key validation
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT sample_id) AS unique_ids
FROM benchmark_samples;

-- 9. Overall dataset validation
SELECT
    CASE
        WHEN COUNT(*) = 50000
        AND COUNT(DISTINCT sample_id) = 50000
        AND COUNT(DISTINCT sample_time) = 50000
        AND COUNT(sample_value) = 50000
        AND MIN(sample_value) >= 0
        AND MAX(sample_value) <= 100
        THEN 'PASSED'
        ELSE 'FAILED'
    END AS validation_status
FROM benchmark_samples;