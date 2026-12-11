USE uav_fleet_db;

-- Scan all partitions
EXPLAIN ANALYZE
SELECT *
FROM partitioned_samples
WHERE HOUR(sample_time) = 5;

-- Scan selected partition
EXPLAIN ANALYZE
SELECT *
FROM partitioned_samples PARTITION (p00_05)
WHERE HOUR(sample_time) = 5;

-- Verify selected partition
EXPLAIN
SELECT *
FROM partitioned_samples PARTITION (p00_05)
WHERE HOUR(sample_time) = 5;

-- Verify result counts
SELECT COUNT(*) AS all_partitions_count
FROM partitioned_samples
WHERE HOUR(sample_time) = 5;

SELECT COUNT(*) AS selected_partition_count
FROM partitioned_samples PARTITION (p00_05)
WHERE HOUR(sample_time) = 5;