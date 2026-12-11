USE uav_fleet_db;

-- Time query without secondary index
EXPLAIN ANALYZE
SELECT *
FROM benchmark_samples
IGNORE INDEX (idx_sample_time, idx_sample_value)
WHERE sample_time >= '2026-01-01 05:00:00'
AND sample_time < '2026-01-01 05:10:00';

-- Time query with index
EXPLAIN ANALYZE
SELECT *
FROM benchmark_samples
WHERE sample_time >= '2026-01-01 05:00:00'
AND sample_time < '2026-01-01 05:10:00';

-- Value query without secondary index
EXPLAIN ANALYZE
SELECT *
FROM benchmark_samples
IGNORE INDEX (idx_sample_time, idx_sample_value)
WHERE sample_value BETWEEN 90 AND 91;

-- Value query with index
EXPLAIN ANALYZE
SELECT *
FROM benchmark_samples
WHERE sample_value BETWEEN 90 AND 91;