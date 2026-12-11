USE uav_fleet_db;

-- Count database objects
SELECT COUNT(*) AS total_tables
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'uav_fleet_db'
AND TABLE_TYPE = 'BASE TABLE';

SELECT COUNT(*) AS total_views
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = 'uav_fleet_db';

SELECT COUNT(*) AS total_procedures
FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'uav_fleet_db'
AND ROUTINE_TYPE = 'PROCEDURE';

SELECT COUNT(*) AS total_triggers
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'uav_fleet_db';

-- Check constraints
SELECT
    CONSTRAINT_TYPE,
    COUNT(*) AS total
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'uav_fleet_db'
GROUP BY CONSTRAINT_TYPE;

-- Check dataset sizes
SELECT 'station' AS table_name, COUNT(*) AS total
FROM station
UNION ALL
SELECT 'operator', COUNT(*) FROM operator
UNION ALL
SELECT 'system_config', COUNT(*) FROM system_config
UNION ALL
SELECT 'benchmark_samples', COUNT(*) FROM benchmark_samples
UNION ALL
SELECT 'partitioned_samples', COUNT(*) FROM partitioned_samples
UNION ALL
SELECT 'audit_log', COUNT(*) FROM audit_log;

-- Check copied benchmark data
SELECT COUNT(*) AS mismatched_samples
FROM benchmark_samples AS b
LEFT JOIN partitioned_samples AS p
    ON b.sample_id = p.sample_id
    AND b.sample_time = p.sample_time
WHERE p.sample_id IS NULL
OR b.sample_value <> p.sample_value;