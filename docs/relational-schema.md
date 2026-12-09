# Relational Database Schema

## Overview

Database: uav_fleet_db
Database Engine: MySQL 8.0
Storage Engine: InnoDB
Character Set: utf8mb4
Collation: utf8mb4_0900_ai_ci

The project is an offline academic database
simulation using synthetic data.

## Current Schema Statistics

- Tables: 10
- Columns: 25
- Primary Keys: 10
- Foreign Keys: 5
- CHECK Constraints: 12
- UNIQUE Constraints: 2
- Total Constraints: 29

## Relational Schema

- station(station_id, station_name)
- operator(operator_id, first_name, last_name)
- mission(mission_id, mission_name, operator_id)
- drone(drone_id, serial_no, model)
- drone_equipment(drone_id, equip_type)
- telemetry_log(drone_id, log_time, sample_value)
- rotary_wing(drone_id)
- fixed_wing(drone_id)
- system_config(param_key, param_value)
- audit_log(audit_id, event_time, table_name,
  operation_type, description)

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
- Database audit records

## Known Limitations

- Specialization constraints are currently
  validated through queries, not enforced.
- Audit records are currently inserted manually.
- Normalization analysis is pending.
- The schema is an initial academic implementation,
  not the final conceptual model.
- Performance benchmarks have not been conducted.