USE uav_fleet_db;

-- Check total records
SELECT COUNT(*) AS total_samples
FROM partitioned_samples;

-- Check partition information
SELECT
    PARTITION_NAME,
    PARTITION_METHOD,
    PARTITION_DESCRIPTION,
    TABLE_ROWS
FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_SCHEMA = 'uav_fleet_db'
AND TABLE_NAME = 'partitioned_samples'
ORDER BY PARTITION_ORDINAL_POSITION;

-- Check exact partition counts
SELECT 'p00_05' AS partition_name, COUNT(*) AS total
FROM partitioned_samples PARTITION (p00_05)

UNION ALL

SELECT 'p06_11', COUNT(*)
FROM partitioned_samples PARTITION (p06_11)

UNION ALL

SELECT 'p12_17', COUNT(*)
FROM partitioned_samples PARTITION (p12_17)

UNION ALL

SELECT 'p18_23', COUNT(*)
FROM partitioned_samples PARTITION (p18_23);

-- Check partition pruning
EXPLAIN
SELECT *
FROM partitioned_samples
WHERE HOUR(sample_time) = 5;

EXPLAIN ANALYZE
SELECT *
FROM partitioned_samples
WHERE HOUR(sample_time) = 5;