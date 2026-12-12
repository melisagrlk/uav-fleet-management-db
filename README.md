# Autonomous UAV Fleet Telemetry and Mission Management System

## Project Overview

This project is a relational database simulation developed for the Database Management Systems course.

The main purpose is to demonstrate relational database design, data integrity, synthetic data generation, automatic audit logging, transactions and query optimization.

The project uses only SQL for database operations. It is an offline academic simulation and does not connect to or control real aircraft.

## Technologies

- MySQL Community Server 8.0.46
- MySQL Workbench
- SQL
- Windows 11
- Git and GitHub

## Database Architecture

| Component | Quantity |
|---|---:|
| Tables | 12 |
| Columns | 31 |
| Primary Keys | 12 |
| Foreign Keys | 5 |
| CHECK Constraints | 12 |
| UNIQUE Constraints | 2 |
| Stored Procedures | 4 |
| Triggers | 3 |
| Views | 3 |
| Additional Benchmark Indexes | 2 |
| Partitions | 4 |

## EER Diagram

The final EER diagram was created using reverse engineering in MySQL Workbench. It represents the implemented database structure.

![Final EER Diagram](docs/diagrams/uav_fleet_eer.png)

Available formats:

- [MySQL Workbench Model](docs/diagrams/uav_fleet_eer.mwb)
- [PDF Diagram](docs/diagrams/uav_fleet_eer.pdf)
- [PNG Diagram](docs/diagrams/uav_fleet_eer.png)

## Database Normalization

The ten core tables were analyzed from First Normal Form (1NF) to Fourth Normal Form (4NF).

The normalization analysis is based on the documented functional and multivalued dependency assumptions.

Primary keys, foreign keys, composite keys, UNIQUE constraints and CHECK constraints are used to maintain data integrity.

## Synthetic Dataset

All sample data was generated using SQL.

| Data | Number of Records |
|---|---:|
| Stations | 3 |
| Operators | 5 |
| System Configuration | 3 |
| Benchmark Samples | 50,000 |
| Partitioned Sample Copies | 50,000 |
| Total Physical Records | 100,011 |

The partitioned table contains a copy of the benchmark dataset. Therefore, the database contains 50,000 original synthetic measurements.

### Dataset Statistics

| Metric | Result |
|---|---:|
| Minimum Value | 0.00 |
| Maximum Value | 100.00 |
| Mean | 49.91 |
| Standard Deviation | 28.84 |
| Invalid Samples | 0 |
| Duplicate Timestamps | 0 |

## Stored Procedures

| Procedure | Purpose |
|---|---|
| generate_benchmark_samples | Generates synthetic sample records |
| add_station | Adds a station record |
| update_config | Updates configuration metadata |
| sample_statistics | Calculates sample statistics |

## Triggers

The database includes three automatic audit triggers.

| Trigger | Event |
|---|---|
| trg_station_insert | AFTER INSERT |
| trg_station_delete | AFTER DELETE |
| trg_config_update | AFTER UPDATE |

These triggers automatically record selected database changes in the audit_log table.

## Views

- v_benchmark_statistics
- v_hourly_statistics
- v_audit_summary

These views provide statistical summaries and simplify analytical queries.

## Transactions and ACID

The following database operations were tested:

- COMMIT
- ROLLBACK
- SAVEPOINT
- Foreign key and CHECK constraint validation
- REPEATABLE READ isolation
- Data persistence after a normal MySQL service restart

All performed tests produced the expected results.

## Performance Benchmark Results

Index benchmarks were repeated five times using EXPLAIN ANALYZE.

| Query | Without Index (ms) | With Index (ms) | Speedup |
|---|---:|---:|---:|
| Time Range | 19.020 | 0.4346 | 43.76x |
| Value Range | 24.658 | 1.5136 | 16.29x |

The values represent mean execution times.

### Partitioning Results

| Method | Scanned Rows | Execution Time (ms) |
|---|---:|---:|
| All Partitions | 50,000 | 9.01 |
| Explicit Partition Selection | 21,600 | 3.66 |

Explicit partition selection improved performance by approximately 2.46 times in a single comparison.

Automatic partition pruning was not observed.

## Project Structure

```text
uav-fleet-management-db/
├── backup/
│   └── uav_fleet_db_full.sql
├── sql/
│   ├── schema/
│   ├── constraints/
│   ├── procedures/
│   ├── triggers/
│   ├── views/
│   └── queries/
├── data/
│   ├── seed/
│   └── synthetic/
├── tests/
├── benchmarks/
├── results/
├── docs/
│   ├── diagrams/
│   └── reports/
│       └── final_project_report.pdf
├── README.md
└── .gitignore
```

## Installation and Usage

### Quick Installation Using SQL Backup

The complete database backup is available here:

[Download Full SQL Database Backup](backup/uav_fleet_db_full.sql)

To restore the database, open the MySQL command-line client and execute the backup file using the SOURCE command.

```sql
SOURCE C:/path/to/backup/uav_fleet_db_full.sql;
```

Replace the example path with the actual file location.

The backup includes all tables, data records, stored procedures, triggers, views, indexes and partitions.

The backup was successfully restored and verified in a separate test database using MySQL 8.0.46.

**Warning:** Import the backup into a fresh MySQL environment. Importing it into an existing database with the same name may overwrite existing tables. Appropriate MySQL privileges are required.

### Manual Installation Using SQL Scripts

MySQL Server 8.0 is required.

The database can be created using the SQL scripts provided in the repository.

For a fresh installation:

1. Execute schema scripts 01 through 10 in numerical order.
2. Execute the seed and synthetic data generation scripts in data/seed.
3. Create the stored procedures.
4. Create the triggers.
5. Create the views.
6. Create the secondary indexes using schema script 11.
7. Create the partitioned table using schema script 12.
8. Execute the validation and analytical queries.

The seed, bulk generation and partition copy scripts should only be executed once on a fresh database.

For the initial indexing experiment, run benchmarks/01_before_index.sql before creating the secondary indexes and benchmarks/02_after_index.sql after creating them.

The generated sample values may differ between installations because RAND() is used.

## Challenges and Solutions

| Challenge | Solution |
|---|---|
| Database connection errors | Verified MySQL connection settings |
| Database selection errors | Added USE statements to SQL scripts |
| Invalid and duplicate records | Applied integrity constraints |
| SQL-only requirement | Used SQL stored procedures for data generation |
| Long audit descriptions | Limited descriptions to 255 characters |
| Partitioning limitations | Used an independent benchmark table |
| Service restart permissions | Used administrator permissions |

## Limitations

- Some core relational tables do not contain sample records.
- Total and disjoint specialization rules are not fully enforced.
- Some relationships from the original proposal were not implemented.
- Audit logging covers selected operations only.
- Long audit descriptions may be truncated.
- Benchmark results depend on the local computer.
- Cache conditions and system load were not controlled.
- Durability was tested with a normal service restart, not a sudden crash.
- The project does not provide real-time aircraft control.

## Documentation

- [Environment Setup](docs/environment-setup.md)
- [Relational Schema](docs/relational-schema.md)
- [Normalization Analysis](docs/normalization-analysis.md)
- [Dataset Generation](docs/dataset-generation.md)
- [Benchmark Results](docs/benchmark-results.md)
- [Final Project Report](docs/reports/final_project_report.pdf)
- [Full SQL Database Backup](backup/uav_fleet_db_full.sql)

## Development Status

- [x] GitHub Repository
- [x] Development Environment Setup
- [x] Conceptual Design
- [x] Database Initialization
- [x] Relational Mapping and Table Creation
- [x] Normalization and Constraints
- [x] Synthetic Data Generation
- [x] Stored Procedures
- [x] Triggers and Audit Logs
- [x] Views and Analytical Queries
- [x] Transactions and ACID
- [x] Indexing and Partitioning
- [x] Testing and Benchmarking
- [x] Final EER Diagram
- [x] Final Report and Documentation

## Author

Melisa Gürlük

Computer Engineering

Istanbul Arel University

December 2026