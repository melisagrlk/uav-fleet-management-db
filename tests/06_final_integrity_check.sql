USE uav_fleet_db;

-- Check table engines
SELECT TABLE_NAME, ENGINE
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'uav_fleet_db'
AND TABLE_TYPE = 'BASE TABLE';

-- Check specialization overlap
SELECT COUNT(*) AS overlapping_subtypes
FROM rotary_wing AS r
INNER JOIN fixed_wing AS f
ON r.drone_id = f.drone_id;

-- Check missing subtypes
SELECT COUNT(*) AS missing_subtypes
FROM drone AS d
LEFT JOIN rotary_wing AS r
ON d.drone_id = r.drone_id
LEFT JOIN fixed_wing AS f
ON d.drone_id = f.drone_id
WHERE r.drone_id IS NULL
AND f.drone_id IS NULL;

-- Check invalid sample values
SELECT COUNT(*) AS invalid_samples
FROM benchmark_samples
WHERE sample_value NOT BETWEEN 0 AND 100;

-- Check duplicate timestamps
SELECT COUNT(*) - COUNT(DISTINCT sample_time)
AS duplicate_timestamps
FROM benchmark_samples;

-- Check final configuration
SELECT * FROM system_config;

-- Check remaining audit records
SELECT COUNT(*) AS total_audit_records
FROM audit_log;

-- Count all physical records
SELECT
    (SELECT COUNT(*) FROM station) +
    (SELECT COUNT(*) FROM operator) +
    (SELECT COUNT(*) FROM mission) +
    (SELECT COUNT(*) FROM drone) +
    (SELECT COUNT(*) FROM drone_equipment) +
    (SELECT COUNT(*) FROM telemetry_log) +
    (SELECT COUNT(*) FROM rotary_wing) +
    (SELECT COUNT(*) FROM fixed_wing) +
    (SELECT COUNT(*) FROM system_config) +
    (SELECT COUNT(*) FROM audit_log) +
    (SELECT COUNT(*) FROM benchmark_samples) +
    (SELECT COUNT(*) FROM partitioned_samples)
AS total_records;