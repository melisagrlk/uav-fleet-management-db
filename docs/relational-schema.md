# Relational Database Schema

## Overview

- Database: uav_fleet_db
- Database Engine: MySQL 8.0.46
- Storage Engine: InnoDB
- Character Set: utf8mb4
- Collation: utf8mb4_0900_ai_ci

The project is an offline academic database simulation using synthetic data.

## Final Schema Statistics

| Component | Count |
|---|---:|
| Tables | 12 |
| Columns | 31 |
| Primary Keys | 12 |
| Foreign Keys | 5 |
| CHECK Constraints | 12 |
| UNIQUE Constraints | 2 |
| Total Constraints | 31 |
| Stored Procedures | 4 |
| Triggers | 3 |
| Views | 3 |
| Additional Benchmark Indexes | 2 |
| Partitions | 4 |

## Relational Schema

### Core Tables

- station(station_id, station_name)
- operator(operator_id, first_name, last_name)
- mission(mission_id, mission_name, operator_id)
- drone(drone_id, serial_no, model)
- drone_equipment(drone_id, equip_type)
- telemetry_log(drone_id, log_time, sample_value)
- rotary_wing(drone_id)
- fixed_wing(drone_id)
- system_config(param_key, param_value)
- audit_log(audit_id, event_time, table_name, operation_type, description)

### Benchmark Tables

- benchmark_samples(sample_id, sample_time, sample_value)
- partitioned_samples(sample_id, sample_time, sample_value)

The partitioned table contains a copy of the benchmark dataset.

## Implemented Concepts

- Strong and weak entities
- Primary and foreign keys
- Composite primary keys
- Multivalued attribute mapping
- Composite attribute mapping
- Specialization and generalization
- Referential integrity
- Domain integrity
- Key-value metadata
- Stored procedures
- Automatic audit logging
- Views and analytical queries
- Transactions and ACID properties
- Indexing and partitioning

## Normalization

The ten core tables were analyzed from 1NF to 4NF based on the documented dependency assumptions.

See [Normalization Analysis](normalization-analysis.md).

## Performance Testing

Indexing and partitioning experiments were performed using 50,000 synthetic samples.

See [Benchmark Results](benchmark-results.md).

## Known Limitations

- Specialization rules are checked using validation queries but are not fully enforced.
- Some core tables do not contain sample records.
- Some relationships from the original proposal were not implemented.
- Audit triggers cover selected database operations only.
- Long audit descriptions may be truncated.
- The benchmark dataset is independent of the telemetry table.
- Automatic partition pruning was not observed.
- The project does not connect to or control real aircraft.

## Final EER Diagram

- [PDF Diagram](diagrams/uav_fleet_eer.pdf)
- [PNG Diagram](diagrams/uav_fleet_eer.png)
- [MySQL Workbench Model](diagrams/uav_fleet_eer.mwb)