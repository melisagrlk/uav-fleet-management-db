# Benchmark Results

## 1. Test Environment

- Database: MySQL Community Server 8.0.46
- Storage Engine: InnoDB
- Operating System: Windows 11
- Dataset: 50,000 synthetic samples
- Benchmark Tool: EXPLAIN ANALYZE
- Number of Runs: 5 per index query configuration
- Project Mode: Offline database simulation

## 2. Indexing Results

Two secondary indexes were created:

- `idx_sample_time`
- `idx_sample_value`

The initial queries were tested before and after index creation.
For repeated measurements, IGNORE INDEX was used to exclude
the two secondary indexes without removing them.

| Run | Time Without Index (ms) | Time With Index (ms) | Value Without Index (ms) | Value With Index (ms) |
|---|---:|---:|---:|---:|
| 1 | 8.230 | 0.437 | 8.140 | 0.694 |
| 2 | 8.110 | 0.420 | 29.300 | 3.940 |
| 3 | 25.000 | 0.422 | 51.400 | 0.996 |
| 4 | 44.500 | 0.472 | 26.200 | 1.200 |
| 5 | 9.260 | 0.422 | 8.250 | 0.738 |
| Average | 19.020 | 0.4346 | 24.658 | 1.5136 |
| Median | 9.260 | 0.422 | 26.200 | 0.996 |

### Performance Summary

| Query | Average Speedup | Execution Time Reduction |
|---|---:|---:|
| Time Range | 43.76x | 97.72% |
| Value Range | 16.29x | 93.86% |

The query execution plans changed from Table Scan to Index Range Scan. Both queries returned the same number of records before and after indexing.

## 3. Partitioning Results

The synthetic dataset was copied into a separate partitioned table.

| Partition | Number of Records |
|---|---:|
| p00_05 | 21,600 |
| p06_11 | 21,600 |
| p12_17 | 6,800 |
| p18_23 | 0 |
| Total | 50,000 |

### Partition Performance

| Metric | All Partitions | Selected Partition |
|---|---:|---:|
| Scanned Records | 50,000 | 21,600 |
| Returned Records | 3,600 | 3,600 |
| Execution Time | 9.01 ms | 3.66 ms |

Explicit partition selection reduced the number of scanned records by 56.8%.

The observed speedup was approximately 2.46x.

Automatic partition pruning was not observed in the tested query.

## 4. ACID Validation

| Property | Test | Result |
|---|---|---|
| Atomicity | COMMIT and ROLLBACK | Passed |
| Consistency | Integrity constraint tests | Passed |
| Isolation | Two concurrent MySQL sessions | Passed |
| Durability | Normal MySQL service restart | Passed |

SAVEPOINT behavior was also tested successfully.

The isolation test confirmed REPEATABLE READ behavior. The durability test confirmed that committed records remained available after a normal service restart.

## 5. Database Validation

| Database Object | Count |
|---|---:|
| Physical Tables | 12 |
| Columns | 31 |
| Primary Key Constraints | 12 |
| Foreign Key Constraints | 5 |
| CHECK Constraints | 12 |
| UNIQUE Constraints | 2 |
| Total Constraints | 31 |
| Stored Procedures | 4 |
| Triggers | 3 |
| Views | 3 |
| Secondary Indexes Added for Benchmarking | 2 |
| Partitions | 4 |

The original benchmark table contains 50,000 synthetic samples. The partitioned table contains a copy of these samples.

## 6. Limitations

- All measurements were collected on a single computer.
- Execution times may vary between runs.
- System load and cache conditions were not strictly controlled.
- Partition performance was compared using a single measurement.
- Automatic partition pruning was not observed.
- Explicit partition selection is not automatic partition pruning.
- The durability test does not cover unexpected system crashes.
- Specialization rules are checked using validation queries but are not fully enforced.
- Some relational tables do not contain synthetic records.
- Long audit descriptions are limited to 255 characters and may be truncated.
- Audit triggers cover selected database operations only.
- The benchmark dataset is independent of the telemetry table.
- The partitioned dataset is a copy, not an independent set of measurements.
- The system uses synthetic data and does not connect to or control real aircraft.
- Execution times represent the final actual time of the root operation reported by EXPLAIN ANALYZE, not total client-side response time.
- The repeated benchmark queries were executed in a fixed order.

## 7. Result Files

- `results/benchmark_results.csv`
- `results/partition_results.csv`

## 8. Conclusion

The experiments demonstrate that secondary indexes can significantly improve the performance of the tested range queries. Explicit partition selection also reduced the number of scanned records.

The results support the use of relational database optimization techniques in an offline academic database simulation. All database operations and benchmark queries were implemented using SQL and MySQL.