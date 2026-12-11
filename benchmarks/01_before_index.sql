USE uav_fleet_db;

-- Check existing indexes
SHOW INDEX FROM benchmark_samples;

-- Time range query
EXPLAIN ANALYZE
SELECT *
FROM benchmark_samples
WHERE sample_time >= '2026-01-01 05:00:00'
AND sample_time < '2026-01-01 05:10:00';

-- Value range query
EXPLAIN ANALYZE
SELECT *
FROM benchmark_samples
WHERE sample_value BETWEEN 90 AND 91;